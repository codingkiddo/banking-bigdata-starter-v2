
#!/usr/bin/env bash
set -euo pipefail

DC="docker compose"

echo "Consuming alerts..."
$DC exec -T kafka kafka-console-consumer --bootstrap-server kafka:29092 --topic bank.alerts --from-beginning --property print.key=true --timeout-ms 0
