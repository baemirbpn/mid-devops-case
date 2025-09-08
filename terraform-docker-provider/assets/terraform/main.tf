terraform {
  required_version = ">= 1.6"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "tf_net" {
  name = "tf_net"
}

resource "docker_image" "nginx" {
  name         = var.nginx_image
  keep_locally = true
}

resource "docker_container" "nginx" {
  count = var.nginx_count
  name  = "tf-nginx-${count.index}"
  image = docker_image.nginx.latest
  ports {
    internal = 80
    external = 8082 + count.index
  }
  networks_advanced {
    name = docker_network.tf_net.name
  }
}

resource "docker_image" "redis" {
  name         = "redis:7-alpine"
  keep_locally = true
}

resource "docker_container" "redis" {
  name  = "tf-redis"
  image = docker_image.redis.latest
  networks_advanced {
    name = docker_network.tf_net.name
  }
}

output "nginx_urls" {
  value = [for i in docker_container.nginx : "http://localhost:${i.ports[0].external}"]
}
