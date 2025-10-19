
#!/usr/bin/env bash
set -euo pipefail

DC="docker compose"

echo "Producing sample auth events (press Ctrl+C to stop)..."
$DC exec -T kafka bash -lc 'cat <<EOF | kafka-console-producer --broker-list kafka:29092 --topic bank.txn.auth
{"txn_id":"t1","account_id":"A1","device_id":"D1","amount_cents":1299,"country":"IN","ip":"1.2.3.4","ts":"2025-10-19T12:00:01.000Z"}
{"txn_id":"t2","account_id":"A1","device_id":"D1","amount_cents":2999,"country":"IN","ip":"1.2.3.4","ts":"2025-10-19T12:00:10.000Z"}
{"txn_id":"t3","account_id":"A1","device_id":"D1","amount_cents":1999,"country":"IN","ip":"1.2.3.4","ts":"2025-10-19T12:00:20.000Z"}
{"txn_id":"t4","account_id":"A1","device_id":"D1","amount_cents":999,"country":"IN","ip":"1.2.3.4","ts":"2025-10-19T12:00:30.000Z"}
{"txn_id":"t5","account_id":"A1","device_id":"D1","amount_cents":499,"country":"IN","ip":"1.2.3.4","ts":"2025-10-19T12:00:40.000Z"}
{"txn_id":"t6","account_id":"A2","device_id":"D2","amount_cents":4599,"country":"US","ip":"5.6.7.8","ts":"2025-10-19T12:01:05.000Z"}
EOF'
