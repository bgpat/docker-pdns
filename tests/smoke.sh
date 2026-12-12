#!/usr/bin/env bash
set -eux

cd "$(dirname "$0")/.."

COMPOSE_FILES=(-f docker-compose.yml -f docker-compose.ci.yml)

docker compose "${COMPOSE_FILES[@]}" build pdns
docker compose "${COMPOSE_FILES[@]}" up -d --wait --wait-timeout 120
curl -sf http://127.0.0.1:8081/api/v1/servers/localhost \
  -H 'X-API-Key: integration-test-key' | grep -q localhost
docker compose "${COMPOSE_FILES[@]}" down -v