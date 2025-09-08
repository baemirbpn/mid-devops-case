## 3) DNS ile keşif (SRV ve A kayıtları)

```bash
# SRV kaydı (port ve ağırlık dahil)
dig @127.0.0.1 -p 8600 hello.service.consul SRV +short

# A kaydı (adres)
dig @127.0.0.1 -p 8600 hello.service.consul A +short
```{{exec}}
