## 1) Consul ve örnek servisleri başlat

Arkaplan script'i Consul (8500/8600) ve Registrator'u başlattı; ayrıca iki servis çalışıyor:

- `hello` (Flask, 8086 → 8080)
- `time` (hashicorp/http-echo, 8087 → 5678)

Kontrol edelim:

```bash
docker ps --format 'table {{.Names}}	{{.Image}}	{{.Ports}}'

# Uygulamalar
curl -fsS http://localhost:8086/
curl -fsS http://localhost:8087/
```{{exec}}

Consul UI'da **Services** sekmesini aç ve `hello`, `time` servislerini gör.
