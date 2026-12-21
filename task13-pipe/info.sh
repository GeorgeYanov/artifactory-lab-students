#!/usr/bin/env bash
# info.sh — выводит контрольную сумму артефакта
set -euo pipefail

if [[ $# -eq 0 ]]; then
  set -- --user admin
fi

curl --fail --silent --show-error "$@" \
  http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
  | grep '"sha256"' | cut -d'"' -f4 | sort -u
