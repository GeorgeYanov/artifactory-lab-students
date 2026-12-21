# Task 12. Паспорт артефакта

Запросил Storage API для `myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz`. Базовый адрес в `downloadUri` и `uri` заменён на `<base-url>`.

```json
{
  "repo": "myapp-local",
  "path": "/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "created": "2026-12-21T07:13:07.237Z",
  "createdBy": "admin",
  "lastModified": "2026-12-21T07:13:07.237Z",
  "modifiedBy": "admin",
  "lastUpdated": "2026-12-21T07:13:07.287Z",
  "downloadUri": "<base-url>/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "mimeType": "application/x-gzip",
  "size": "192",
  "checksums": {
    "sha1": "5d192f24dbd15233116c6af8fe3cdfa947a181d2",
    "md5": "8a0f71a7f84d38b77ba858b63b895636",
    "sha256": "9d911780978f4bdfc353b8c8585f9c4852dc9395ca1a2d5b731ace175b7f6176"
  },
  "originalChecksums": {
    "sha256": "9d911780978f4bdfc353b8c8585f9c4852dc9395ca1a2d5b731ace175b7f6176"
  },
  "uri": "<base-url>/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
}
```

Поле `children` в ответе `GET /artifactory/api/storage/myapp-local/myapp/` содержало две папки:

```json
[
  { "uri": "/1.0.0", "folder": true },
  { "uri": "/1.0.1", "folder": true }
]
```
