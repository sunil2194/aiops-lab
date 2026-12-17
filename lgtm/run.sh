#!/bin/bash
# Node Exporter: host CPU/mem/disk metrics, only reachable from containers
docker run -d --name node-exporter --restart unless-stopped --net=host --pid=host \
  -v /:/host:ro,rslave quay.io/prometheus/node-exporter:latest \
  --path.rootfs=/host --web.listen-address=172.17.0.1:9100
# Grafana LGTM stack with our custom collector config
docker run -d --name lgtm --restart unless-stopped \
  -p 127.0.0.1:3000:3000 -p 127.0.0.1:9090:9090 -p 127.0.0.1:4317:4317 -p 127.0.0.1:4318:4318 \
  -v lgtm-data:/data -v /opt/lgtm/otelcol-config.yaml:/otel-lgtm/otelcol-config.yaml:ro \
  grafana/otel-lgtm
