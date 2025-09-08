## 5) KV store kullanımı

```bash
# Yaz
curl -fsS -X PUT -d 'blue' http://localhost:8500/v1/kv/app/theme

# Oku (raw)
curl -fsS "http://localhost:8500/v1/kv/app/theme?raw"
```{{exec}}
