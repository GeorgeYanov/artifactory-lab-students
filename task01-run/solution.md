# Task 01. Запуск стенда

Стенд запущен из корня репозитория командой `docker compose up -d --wait`.
Оба контейнера прошли проверки готовности.

Вывод `docker compose ps`:

```text
NAME                   IMAGE                                                   COMMAND                  SERVICE       CREATED         STATUS                        PORTS
artifactory            releases-docker.jfrog.io/jfrog/artifactory-oss:latest   "/usr/local/bin/fips…"   artifactory   6 minutes ago   Up About a minute (healthy)   0.0.0.0:8081-8082->8081-8082/tcp, [::]:8081-8082->8081-8082/tcp
artifactory-postgres   postgres:16-alpine                                      "docker-entrypoint.s…"   postgres      6 minutes ago   Up About a minute (healthy)   5432/tcp
```
