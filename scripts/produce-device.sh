
#!/usr/bin/env bash
set -euo pipefail

DC="docker compose"

echo "Producing device profiles..."
$DC exec -T kafka bash -lc 'cat <<EOF | kafka-console-producer --broker-list kafka:29092 --topic bank.device.profile --property parse.key=true --property key.separator=:
D1:{"device_id":"D1","known_country":"IN","risk_score":0.2}
D2:{"device_id":"D2","known_country":"IN","risk_score":0.6}
EOF'
