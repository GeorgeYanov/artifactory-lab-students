# Task 09. Скачивание артефакта

Скачал архив из `myapp-local/myapp/1.0.0/` через `GET` с авторизацией `admin` и сохранил его в `task09-download`.

Вывод `ls -la myapp-1.0.0.tar.gz` с обезличенным именем владельца:

```text
-rw-r--r-- 1 <user> 197609 192 Dec 21 10:13 myapp-1.0.0.tar.gz
```

Вывод `tar -tzf myapp-1.0.0.tar.gz`:

```text
./
./main.py
./VERSION
```
