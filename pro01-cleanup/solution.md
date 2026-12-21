# Pro 01. Retention

Опубликовал пять тестовых архивов в `myapp-local/myapp-pro01-retention/` и запустил [`cleanup.sh`](cleanup.sh) с `ART_APP_PATH=myapp-pro01-retention`.

```text
Найдено версий: 5, оставляем последние 2
Удалено: 1.0.0
Удалено: 1.0.1
Удалено: 1.0.2
```

Список `children` из ответа `GET /artifactory/api/storage/myapp-local/myapp-pro01-retention/`.

```json
{
  "children": [
    { "uri": "/1.0.3", "folder": true },
    { "uri": "/1.0.4", "folder": true }
  ]
}
```

На повторном запуске скрипт насчитал две версии. SHA-256 архивов из task06–15 сохранились.
