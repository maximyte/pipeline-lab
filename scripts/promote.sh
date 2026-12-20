#!/usr/bin/env bash
set -euo pipefail
version=${1:?Укажите версию}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || exit 1
src=localhost:8081/docker/maximyte/pipeline-lab:$version
stage=localhost:8081/docker-staging-local/pipeline-lab:$version
docker pull --platform linux/amd64 "$src"
docker tag "$src" "$stage"
docker push "$stage"
jf rt docker-promote pipeline-lab docker-staging-local docker-release-local \
  --source-tag="$version" --target-tag="$version" --copy=true
jf rt s "docker-release-local/pipeline-lab/$version/*" --limit=5
