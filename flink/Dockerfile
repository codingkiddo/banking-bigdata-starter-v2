
FROM flink:1.19.1-scala_2.12

USER root
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# Download Kafka connectors into /opt/flink/lib
ADD get-connectors.sh /opt/flink/get-connectors.sh
RUN chmod +x /opt/flink/get-connectors.sh && /opt/flink/get-connectors.sh

USER flink
