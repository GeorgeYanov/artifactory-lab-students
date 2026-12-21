#!/usr/bin/env bash
# Оставляет две последние версии приложения.
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source "$script_dir/../pro05-secrets/artifactory.sh"

keep=2
versions=$(myapp_versions)
if [[ -z "$versions" ]]; then
  printf '%s\n' 'Найдено версий: 0, удалять нечего.'
  exit 0
fi

total=$(printf '%s\n' "$versions" | wc -l)
printf 'Найдено версий: %d, оставляем последние %d\n' "$total" "$keep"
if (( total <= keep )); then
  exit 0
fi

to_delete=$(printf '%s\n' "$versions" | head -n "$((total - keep))")
while IFS= read -r version; do
  art_curl --fail --request DELETE --output /dev/null "$ART_URL/$ART_REPO/$ART_APP_PATH/$version/"
  printf 'Удалено: %s\n' "$version"
done <<< "$to_delete"
