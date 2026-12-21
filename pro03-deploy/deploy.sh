#!/usr/bin/env bash
# Скачивает последнюю версию и заменяет deploy/ после проверки архива.
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source "$script_dir/../pro05-secrets/artifactory.sh"

target="$script_dir/deploy"
lock="$script_dir/.deploy.lock"
work=$(mktemp -d "$script_dir/.deploy.XXXXXX")
lock_acquired=false

cleanup() {
  if [[ -d "$work/previous" && ! -e "$target" && ! -L "$target" ]]; then
    if ! mv -- "$work/previous" "$target"; then
      printf 'Предыдущая версия сохранена в %s/previous\n' "$work" >&2
      rmdir -- "$lock"
      return 1
    fi
  fi
  rm -rf -- "$work"
  if $lock_acquired; then
    rmdir -- "$lock"
  fi
}
trap cleanup EXIT

if ! mkdir -- "$lock"; then
  printf '%s\n' 'Не удалось получить блокировку деплоя.' >&2
  exit 1
fi
lock_acquired=true

versions=$(myapp_versions)
if [[ -z "$versions" ]]; then
  printf '%s\n' 'В репозитории нет версий приложения.' >&2
  exit 1
fi
latest=$(printf '%s\n' "$versions" | tail -n 1)
printf 'Последняя версия: %s\n' "$latest"

artifact="myapp-$latest.tar.gz"
art_curl --fail --output "$work/$artifact" "$ART_URL/$ART_REPO/$ART_APP_PATH/$latest/$artifact"
mkdir -- "$work/release"
tar -xzf "$work/$artifact" -C "$work/release"
if [[ ! -f "$work/release/VERSION" || "$(cat "$work/release/VERSION")" != "$latest" ]]; then
  printf '%s\n' 'Файл VERSION в архиве должен совпадать с версией в Artifactory.' >&2
  exit 1
fi

if [[ -L "$target" || ( -e "$target" && ! -d "$target" ) ]]; then
  printf '%s\n' 'Путь deploy должен быть каталогом.' >&2
  exit 1
fi
if [[ -d "$target" ]]; then
  mv -- "$target" "$work/previous"
fi
mv -- "$work/release" "$target"
printf 'Развёрнута версия: %s\n' "$(cat "$target/VERSION")"
