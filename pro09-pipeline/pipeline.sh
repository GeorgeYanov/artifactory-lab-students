#!/usr/bin/env bash
# Публикует версию, запускает деплой и проверяет результат.
set -euo pipefail

version="${1:?Использование: ./pipeline.sh <версия>}"
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

printf '=== Этап 1: публикация %s ===\n' "$version"
"$script_dir/../pro02-publish/publish.sh" "$@"

printf '%s\n' '=== Этап 2: деплой ==='
"$script_dir/../pro03-deploy/deploy.sh"

printf '%s\n' '=== Этап 3: проверка ==='
actual=$(cat "$script_dir/../pro03-deploy/deploy/VERSION")
if [[ "$actual" != "$version" ]]; then
  printf 'ПРОВАЛ: просили %s, а развернулась %s\n' "$version" "$actual" >&2
  exit 1
fi

printf 'OK: в продуктиве версия %s\n' "$actual"
