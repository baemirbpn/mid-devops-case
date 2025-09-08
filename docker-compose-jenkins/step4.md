## 4) Pipeline'ı çalıştır

UI üzerinden **Build Now** diyebilir veya REST API ile tetikleyebilirsin. CSRF için crumb alarak çağırıyoruz:

```bash
# Crumb al
CRUMB_JSON=$(curl -fsS -u admin:admin 'http://localhost:8080/crumbIssuer/api/json')
CRUMB=$(echo "$CRUMB_JSON" | jq -r '.crumb')
CRUMB_FIELD=$(echo "$CRUMB_JSON" | jq -r '.crumbRequestField')

# Build tetikle
curl -fsS -u admin:admin -H "$CRUMB_FIELD: $CRUMB" -X POST "http://localhost:8080/job/compose-demo/build?delay=0sec" -o /dev/null

echo "Build tetiklendi. Log akışını ve stage'leri Jenkins UI'dan izle."
```{{exec}}
