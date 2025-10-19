
-- Flink SQL: Banking alerts (velocity + device geo mismatch)
-- Assumes Kafka & Schema Registry are running. Using plain JSON for simplicity.

-- SOURCE: auth attempts
CREATE TABLE IF NOT EXISTS auth_events (
  txn_id STRING,
  account_id STRING,
  device_id STRING,
  amount_cents BIGINT,
  country STRING,
  ip STRING,
  ts TIMESTAMP(3),
  WATERMARK FOR ts AS ts - INTERVAL '10' SECOND
) WITH (
  'connector' = 'kafka',
  'topic' = 'bank.txn.auth',
  'properties.bootstrap.servers' = 'kafka:29092',
  'format' = 'json',
  'scan.startup.mode' = 'latest-offset'
);

-- LOOKUP: device known country / risk (kept as a compacted topic, but here just a KV stream)
CREATE TABLE IF NOT EXISTS device_risk (
  device_id STRING,
  known_country STRING,
  risk_score DOUBLE,
  PRIMARY KEY (device_id) NOT ENFORCED
) WITH (
  'connector' = 'kafka',
  'topic' = 'bank.device.profile',
  'properties.bootstrap.servers' = 'kafka:29092',
  'key.format' = 'json',
  'value.format' = 'json'
);

-- SINK: alerts (upsert)
CREATE TABLE IF NOT EXISTS alerts (
  alert_key STRING,
  txn_id STRING,
  rule STRING,
  score DOUBLE,
  details STRING,
  ts TIMESTAMP(3),
  PRIMARY KEY (alert_key) NOT ENFORCED
) WITH (
  'connector' = 'upsert-kafka',
  'topic' = 'bank.alerts',
  'properties.bootstrap.servers' = 'kafka:29092',
  'key.format' = 'json',
  'value.format' = 'json'
);

-- RULE 1: 5+ auths in 2 minutes per account
INSERT INTO alerts
SELECT
  CONCAT(account_id, '-', DATE_FORMAT(window_end, 'yyyy-MM-dd HH:mm:ss')) AS alert_key,
  CAST(NULL AS STRING) AS txn_id,
  'VELOCITY_5_IN_2M' AS rule,
  LEAST(COUNT(*) * 0.2, 1.0) AS score,
  CONCAT('count=', CAST(COUNT(*) AS STRING)) AS details,
  window_end AS ts
FROM TABLE(
  TUMBLE(TABLE auth_events, DESCRIPTOR(ts), INTERVAL '2' MINUTE)
)
GROUP BY account_id, window_start, window_end
HAVING COUNT(*) >= 5;

-- RULE 2: device country mismatch (lookup join)
INSERT INTO alerts
SELECT
  a.txn_id AS alert_key,
  a.txn_id,
  'DEVICE_GEO_MISMATCH' AS rule,
  0.7 AS score,
  CONCAT('ip_country=', a.country, ' known_country=', dr.known_country) AS details,
  a.ts
FROM auth_events AS a
LEFT JOIN device_risk AS dr
ON a.device_id = dr.device_id
WHERE dr.known_country IS NOT NULL AND a.country <> dr.known_country;
