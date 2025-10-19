
#!/usr/bin/env bash
set -euo pipefail

DC="docker compose"

echo "Creating topics..."
$DC exec -T kafka kafka-topics --create --if-not-exists --topic bank.txn.auth --bootstrap-server kafka:29092 --replication-factor 1 --partitions 6
$DC exec -T kafka kafka-topics --create --if-not-exists --topic bank.device.profile --bootstrap-server kafka:29092 --replication-factor 1 --partitions 3 --config cleanup.policy=compact
$DC exec -T kafka kafka-topics --create --if-not-exists --topic bank.alerts --bootstrap-server kafka:29092 --replication-factor 1 --partitions 6
echo "Topics ready."
