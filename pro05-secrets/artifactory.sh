#!/usr/bin/env bash
# Общие настройки для cleanup.sh, publish.sh и deploy.sh.

: "${ART_PASSWORD:?Задайте переменную ART_PASSWORD}"
ART_URL="${ART_URL:-http://localhost:8081/artifactory}"
ART_REPO="${ART_REPO:-myapp-local}"
ART_APP_PATH="${ART_APP_PATH:-myapp}"
ART_USER="${ART_USER:-admin}"

version_pattern='^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$'
segment_pattern='^[a-zA-Z0-9][a-zA-Z0-9._-]*$'
if [[ ! "$ART_REPO" =~ $segment_pattern || ! "$ART_APP_PATH" =~ $segment_pattern ]]; then
  printf '%s\n' 'ART_REPO и ART_APP_PATH должны быть отдельными сегментами пути.' >&2
  exit 1
fi

art_curl() {
  local credentials
  credentials=$(printf '%s:%s' "$ART_USER" "$ART_PASSWORD" | base64 | tr -d '\r\n')
  printf 'header = "Authorization: Basic %s"\n' "$credentials" \
    | curl --disable --silent --show-error --max-time 60 --config - "$@"
}

myapp_versions() {
  local python="${ART_PYTHON:-python3}"
  if [[ -z "${ART_PYTHON:-}" ]] && ! command -v "$python" >/dev/null; then
    python=python
  fi

  art_curl --fail "$ART_URL/api/storage/$ART_REPO/$ART_APP_PATH/" \
    | "$python" -c '
import json
import re
import sys

sys.stdout.reconfigure(newline="\n")
pattern = re.compile(sys.argv[1])
versions = []
for child in json.load(sys.stdin)["children"]:
    version = child.get("uri", "").removeprefix("/")
    if child.get("folder") is True and pattern.fullmatch(version):
        versions.append(version)

for version in sorted(versions, key=lambda text: tuple(map(int, text.split(".")))):
    print(version)
' "$version_pattern"
}
