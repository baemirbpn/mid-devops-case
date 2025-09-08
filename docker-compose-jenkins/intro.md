# Docker Compose + Jenkins Pipeline (Mid-Level)

**Hedefler**

- Flask API + Nginx (reverse proxy) + Redis içeren bir mikroservis uygulamasını Docker **Compose** ile derlemek ve yerelde doğrulamak
- **Jenkins Declarative Pipeline** ile imajları **local Docker registry**'ye push etmek
- Versiyonlanmış imajlarla Compose üzerinden **deploy** ve **health check** yapmak

> Ortam otomatik olarak hazırlanıyor (Docker registry + Jenkins container). 8080 (Jenkins) ve 8081 (uygulama) portlarını kullanacağız.
