#!/usr/bin/env bash
# checked-upload.sh — загрузка с проверкой контрольной суммы на приёме
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

artifact="myapp-1.0.1.tar.gz"
if [[ $# -eq 0 ]]; then
  set -- --user admin
fi

sum="${CHECKSUM_SHA256:-}"
if [[ -z "$sum" ]]; then
  if command -v sha256sum >/dev/null; then
    sum=$(sha256sum "$artifact")
  else
    sum=$(shasum -a 256 "$artifact")
  fi
  sum=${sum%% *}
fi

curl --silent --show-error --fail-with-body "$@" \
  -H "X-Checksum-Sha256: $sum" \
  -T "$artifact" \
  -w '\nHTTP %{http_code}\n' \
  http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz
