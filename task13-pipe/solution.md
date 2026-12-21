# Task 13. Извлечение SHA-256

Конвейер из `info.sh`:

```bash
curl --fail --silent --show-error "$@" \
  http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
  | grep '"sha256"' | cut -d'"' -f4 | sort -u
```

`sort -u` убирает дубликат из `originalChecksums`. Фактический вывод скрипта:

```text
9d911780978f4bdfc353b8c8585f9c4852dc9395ca1a2d5b731ace175b7f6176
```
