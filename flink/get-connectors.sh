
#!/usr/bin/env bash
set -euo pipefail

cd /opt/flink/lib

echo "Downloading Flink Kafka connectors..."
# Core Kafka connector (DataStream)
curl -L -o flink-connector-kafka-1.19.1.jar   https://repo1.maven.org/maven2/org/apache/flink/flink-connector-kafka/1.19.1/flink-connector-kafka-1.19.1.jar

# SQL connector artifact for convenience in SQL Client
curl -L -o flink-sql-connector-kafka-1.19.1.jar   https://repo1.maven.org/maven2/org/apache/flink/flink-sql-connector-kafka/1.19.1/flink-sql-connector-kafka-1.19.1.jar

echo "Done."


# Iceberg runtime for Flink 1.19 (works with Iceberg 1.6.x)
curl -L -o iceberg-flink-runtime-1.19-1.6.1.jar   https://repo1.maven.org/maven2/org/apache/iceberg/iceberg-flink-runtime-1.19/1.6.1/iceberg-flink-runtime-1.19-1.6.1.jar
