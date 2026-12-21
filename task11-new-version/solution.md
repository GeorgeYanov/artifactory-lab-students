# Task 11. Выпуск версии 1.0.1

В новой сборке `main.py` выводит `hello from myapp v1.0.1`, а `VERSION` содержит `1.0.1`. После сборки загрузил `myapp-1.0.1.tar.gz` через PowerShell в `myapp-local/myapp/1.0.1/`. Artifactory вернул `HTTP 201`.

Обе версии видны в [дереве Artifactory](solution.png). Сверил SHA-256 каждой версии в интерфейсе и в Storage API:

| Версия | SHA-256 |
| --- | --- |
| `1.0.0` | `9d911780978f4bdfc353b8c8585f9c4852dc9395ca1a2d5b731ace175b7f6176` |
| `1.0.1` | `733502384c64cb073d0a17a343011ccad296480126f994c6c336a3d920242bde` |
