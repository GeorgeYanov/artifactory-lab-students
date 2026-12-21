# Task 06. Сборка приложения

Приложение выводит `hello from myapp`. В файле `VERSION` указана версия `1.0.0`.

```bash
tar -czf myapp-1.0.0.tar.gz -C myapp .
tar -tzf myapp-1.0.0.tar.gz
```

Содержимое архива (192 байта):

```text
./
./main.py
./VERSION
```
