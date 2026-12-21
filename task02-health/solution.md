# Task 02. Проверка готовности

`curl.exe -fsS -w "\nHTTP %{http_code}\n" http://localhost:8082/router/api/v1/system/health`

```text
{
	"router": {
		"node_id": "ee33d1cd333b",
		"state": "HEALTHY",
		"message": "OK",
		"required_service_types": [
			"jfrt",
			"jfac",
			"jfmd",
			"jffe",
			"jfob",
			"jfcfg",
			"jfevt",
			"jftpl",
			"jfbus"
		]
	},
	"services": [
		{
			"service_id": "jfac@01mabmpj14e2q90dms9yrx13q1",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfbus@01mabmp7t9b9sn0qghms7j12c3",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfcfg@01mabmpj14e2q90dms9yrx13q1",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfevt@01mabmpj14e2q90dms9yrx13q1",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jffe@01mabmpj14e2q90dms9yrx13q1",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfmd@01mabmpgvqm2bbjwysqs4ea9th",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfob@01mabmp7t9b9sn0qghms7j12c3",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfrt@01mabmyxbktves1cdp5vvj012j",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jftpl@0000",
			"node_id": "ee33d1cd333b",
			"state": "HEALTHY",
			"message": "OK"
		}
	]
}
HTTP 200
```

`curl.exe -fsS -o NUL -w "HTTP %{http_code}" http://localhost:8082/ui/`

```text
HTTP 200
```
