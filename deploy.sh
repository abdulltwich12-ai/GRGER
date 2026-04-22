#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "$ROOT_DIR/runtime.env" ]]; then
  echo "Missing $ROOT_DIR/runtime.env"
  echo "Copy runtime.env.example to runtime.env and fill real VPS values first."
  exit 1
fi

docker compose \
  --env-file "$ROOT_DIR/runtime.env" \
  -f "$ROOT_DIR/docker-compose.yml" \
  up -d --build

echo "Deployment completed."
