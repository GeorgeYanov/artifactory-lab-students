# Task 15. Поиск артефактов через AQL

Запрос по имени вернул три архива, включая тестовую загрузку из task14:

```text
items.find({"repo": "myapp-local", "name": {"$match": "myapp*"}})
```

- `myapp/1.0.0/myapp-1.0.0.tar.gz`
- `myapp/1.0.1/myapp-1.0.1.tar.gz`
- `myapp/1.0.1-checked/myapp-1.0.1.tar.gz`

Итоговый запрос по пути версии `1.0.0`:

```bash
curl --fail --silent --show-error --user admin -X POST \
  -H 'Content-Type: text/plain' \
  --data-binary 'items.find({"repo": "myapp-local", "path": {"$match": "myapp/1.0.0*"}})' \
  http://localhost:8081/artifactory/api/search/aql
```

В ответе ровно один файл (`range.total = 1`), `myapp/1.0.0/myapp-1.0.0.tar.gz` размером 192 байта.
