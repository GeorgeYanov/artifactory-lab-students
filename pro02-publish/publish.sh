#!/usr/bin/env bash
# Собирает архив и публикует релиз.
set -euo pipefail

version="${1:?Использование: ./publish.sh <версия>}"
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source "$script_dir/../pro05-secrets/artifactory.sh"

if [[ $# -ne 1 || ! "$version" =~ $version_pattern ]]; then
  printf '%s\n' 'Укажите одну версию в формате X.Y.Z.' >&2
  exit 1
fi

app_source="${ART_SOURCE_DIR:-$PWD/myapp}"
if [[ -z "${ART_SOURCE_DIR:-}" && ! -d "$app_source" ]]; then
  app_source="$script_dir/../task06-build-app/myapp"
fi
if [[ ! -d "$app_source" ]]; then
  printf 'Каталог приложения не найден: %s\n' "$app_source" >&2
  exit 1
fi

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -- "$work/myapp"
cp -R -- "$app_source/." "$work/myapp/"
rm -f -- "$work/myapp/VERSION"
printf '%s\n' "$version" > "$work/myapp/VERSION"

artifact="myapp-$version.tar.gz"
archive="$work/$artifact"
destination="$ART_REPO/$ART_APP_PATH/$version/$artifact"
tar -czf "$archive" -C "$work/myapp" .

if ! code=$(art_curl --output /dev/null --write-out '%{http_code}' --upload-file "$archive" "$ART_URL/$destination"); then
  printf '%s\n' 'Ошибка публикации: запрос не выполнен.' >&2
  exit 1
fi
if [[ "$code" != 201 ]]; then
  printf 'Ошибка публикации: HTTP %s\n' "$code" >&2
  exit 1
fi

mv -f -- "$archive" "$PWD/$artifact"
printf 'Опубликовано: %s (HTTP %s)\n' "$destination" "$code"
