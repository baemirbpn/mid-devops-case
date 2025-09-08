## 5) Sonuçları doğrula

**A**) Local registry'ye push edildi mi?

```bash
# Repos
curl -fsS http://localhost:5000/v2/_catalog | jq .

# Tag'leri kontrol et (örnek: kc-demo-api)
curl -fsS http://localhost:5000/v2/kc-demo-api/tags/list | jq . || true
curl -fsS http://localhost:5000/v2/kc-demo-web/tags/list | jq . || true
```{{exec}}

**B**) Deploy edilmiş uygulama cevap veriyor mu?

```bash
for i in {1..30}; do curl -fsS http://localhost:8081/ | grep -i "Hello" && break || sleep 1; done
curl -fsS http://localhost:8081/health
```{{exec}}

> İşin bittiğinde temizlik için: `docker compose -f /root/workshop/compose-jenkins/project/docker-compose.ci.yml down && docker rm -f jenkins registry || true`
