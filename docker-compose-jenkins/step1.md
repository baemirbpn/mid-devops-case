## 1) Ortamı doğrula

Aşağıdaki komutlar **otomatik** çalıştırılır. Jenkins ve registry'yi bekliyoruz.

```bash
# Docker ve compose plug-in mevcut mu?
docker --version && docker compose version

# Çalışan container'lar
docker ps

# Jenkins hazır olana kadar bekle
until curl -fsS http://localhost:8080/login >/dev/null; do echo "Jenkins starting..."; sleep 2; done; echo "Jenkins is up ✅"

# Registry çalışıyor mu?
curl -fsS http://localhost:5000/v2/_catalog || true
```{{exec}}
