## 3) Jenkins'i aç ve pipeline'ı incele

Jenkins UI: **http://127.0.0.1:8080**  

Kullanıcı: **admin** • Şifre: **admin**

> **compose-demo** isminde bir Pipeline job otomatik oluşturuldu. Script, `/workspace/Jenkinsfile` dosyasından okunur.

Jenkinsfile'ı terminalden hızlıca görüntülemek için:

```bash
sed -n '1,160p' /root/workshop/compose-jenkins/project/Jenkinsfile
```{{exec}}
