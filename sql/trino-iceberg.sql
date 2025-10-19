
-- Run inside Trino CLI or any SQL tool connected to http://localhost:8085
-- Create an Iceberg schema named 'bank' backed by MinIO bucket 'lakehouse'
CREATE SCHEMA IF NOT EXISTS iceberg.bank
WITH (location = 's3://lakehouse/bank');

-- Example table (for ad-hoc testing)
CREATE TABLE IF NOT EXISTS iceberg.bank.alerts_demo (
  alert_key VARCHAR,
  txn_id VARCHAR,
  rule VARCHAR,
  score DOUBLE,
  details VARCHAR,
  ts TIMESTAMP
)
WITH (format = 'PARQUET');
