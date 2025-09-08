## 4) Health check bozulmasını simüle et

Flask servis, `/tmp/unhealthy` dosyası varsa `/health`'te 500 döner. Degrade edelim:

```bash
# Sağlıklıyken
curl -i http://localhost:8086/health

# Unhealthy işaretle
docker exec hello sh -c 'touch /tmp/unhealthy'

# Birkaç saniye bekleyip tekrar kontrol et
sleep 6
curl -i http://localhost:8086/health

# Consul'da health durumu
curl -fsS "http://localhost:8500/v1/health/checks/hello" | jq -r '.[].Status'
```{{exec}}
