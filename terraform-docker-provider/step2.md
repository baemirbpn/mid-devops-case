## 2) Plan ve Apply

```bash
cd /root/workshop/terraform-docker

# Plan
terraform plan

# Uygula
terraform apply -auto-approve

# Çıktılar
terraform output

# Endpointleri kontrol et
curl -fsS http://localhost:8082 | head -n 5 || true
curl -fsS http://localhost:8083 | head -n 5 || true
```{{exec}}
