# Task 05. Список репозиториев через API

Выполнен запрос `GET /artifactory/api/repositories` на `localhost:8081` с Basic Auth под `admin`.

Команда для повторной проверки (`curl.exe` запросит пароль):

```powershell
curl.exe --user admin http://localhost:8081/artifactory/api/repositories
```

Ответ API (`HTTP 200`). Базовый адрес в полях `url` заменён на `<base-url>`.

```json
[ {
  "key" : "example-repo-local",
  "description" : "Example artifactory repository",
  "type" : "LOCAL",
  "url" : "<base-url>/artifactory/example-repo-local",
  "packageType" : "Generic"
}, {
  "key" : "myapp-local",
  "description" : "",
  "type" : "LOCAL",
  "url" : "<base-url>/artifactory/myapp-local",
  "packageType" : "Generic"
} ]
```
