#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export VERSION=${1:?Укажите версию}
[[ $VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || exit 1
compose=(docker compose -f docker-compose.deploy.yml)
"${compose[@]}" pull --quiet
"${compose[@]}" up -d --no-build
curl -fsS --retry 8 --retry-all-errors --retry-delay 1 localhost:8080/health |
  tee /dev/stderr | jq -e '.status == "ok"'
curl -fsS localhost:8080/ | tee /dev/stderr | jq -e --arg v "$VERSION" '.version == $v'
"${compose[@]}" ps
