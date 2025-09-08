## 2) HTTP API ile servisleri listele

```bash
# Tüm servis isimleri
curl -fsS http://localhost:8500/v1/catalog/services | jq .

# hello servisinin örnekleri
curl -fsS "http://localhost:8500/v1/catalog/service/hello" | jq '.[0] | {ServiceName, ServiceAddress, ServicePort}'

# Health bilgisi
curl -fsS "http://localhost:8500/v1/health/checks/hello" | jq -r '.[].Status'
```{{exec}}
