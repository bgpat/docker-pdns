#!/usr/bin/env bash
set -eux

cd "$(dirname "$0")/.."

docker compose build pdns
docker compose up -d --wait --wait-timeout 120
curl -sf http://127.0.0.1:8081/api/v1/servers/localhost \
  -H 'X-API-Key: integration-test-key' | grep -q localhost
docker compose down -v