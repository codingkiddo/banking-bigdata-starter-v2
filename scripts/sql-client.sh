
#!/usr/bin/env bash
set -euo pipefail

DC="docker compose"

# Run the Flink SQL client and execute the alerts.sql file
$DC exec -it flink-jobmanager /opt/flink/bin/sql-client.sh -f /opt/sql/alerts.sql
