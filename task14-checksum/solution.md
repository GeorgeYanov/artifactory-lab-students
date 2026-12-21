# Task 14. Проверка SHA-256 при загрузке

Проверил `checked-upload.sh` на архиве `myapp-1.0.1.tar.gz` в `myapp-local/myapp/1.0.1-checked/`.

| Заголовок `X-Checksum-Sha256` | Ответ Artifactory |
| --- | --- |
| SHA-256 локального архива | `HTTP 201 Created` |
| `0000` | `HTTP 409 Conflict`, контрольная сумма отклонена политикой `LocalRepoChecksumPolicy: CLIENT` |

До и после ответа `409` Storage API вернул одинаковые `lastModified` (`2026-12-21T07:23:47.959Z`) и `checksums.sha256`:

```text
733502384c64cb073d0a17a343011ccad296480126f994c6c336a3d920242bde
```
