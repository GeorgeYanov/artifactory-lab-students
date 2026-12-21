# Pro 05. Пароли вне кода

[`publish.sh`](../pro02-publish/publish.sh) подключает [`artifactory.sh`](artifactory.sh), который проверяет переменную `ART_PASSWORD`.

```bash
: "${ART_PASSWORD:?Задайте переменную ART_PASSWORD}"
```

Без `ART_PASSWORD` скрипт вывел `Задайте переменную ART_PASSWORD` и завершился с кодом `1`. С заданной переменной он вернул `HTTP 201` для архива `myapp-1.2.0.tar.gz`.

Проверил `curl -n` с отдельным временным netrc-файлом через `NETRC`. Artifactory вернул `HTTP 200` и список репозиториев. Базовый адрес в ответе заменён на `<base-url>`.

```json
[
  {
    "key": "example-repo-local",
    "description": "Example artifactory repository",
    "type": "LOCAL",
    "url": "<base-url>/artifactory/example-repo-local",
    "packageType": "Generic"
  },
  {
    "key": "myapp-local",
    "description": "",
    "type": "LOCAL",
    "url": "<base-url>/artifactory/myapp-local",
    "packageType": "Generic"
  }
]
```

Для CI выбрал бы переменную, которую хранилище секретов передаёт только задаче публикации. Так пароль не нужно записывать на диск CI-агента. Право публикации стоит ограничить целевым репозиторием.
