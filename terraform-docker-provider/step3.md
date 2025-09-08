## 3) Scale (count) ile güncelle

Nginx sayısını 3'e çıkaralım:

```bash
cd /root/workshop/terraform-docker

export TF_VAR_nginx_count=3
terraform apply -auto-approve

# 3. instance da çalışıyor mu?
curl -fsS http://localhost:8084 | head -n 5 || true
```{{exec}}
