## 2) Compose ile lokal çalıştır

Önce uygulamayı lokal olarak derleyip doğrulayalım:

```bash
cd /root/workshop/compose-jenkins/project
docker compose build

# Arka planda ayağa kaldır
docker compose up -d

# Uygulama cevap veriyor mu?
for i in {1..30}; do curl -fsS http://localhost:8081/ && break || sleep 1; done

# Health endpoint
curl -fsS http://localhost:8081/health

# Durdur (pipeline adımında tekrar açacağız)
docker compose down
```{{exec}}
