terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}
provider "docker" {}
resource "docker_network" "lab" {
  name = "ssed-tf-network"
}
resource "docker_image" "web" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}
resource "docker_container" "web" {
  name  = "ssed-tf-web"
  image = docker_image.web.image_id
  networks_advanced {
    name = docker_network.lab.name
  }
  ports {
    internal = 80
    external = 18080
    ip       = "127.0.0.1"
  }
  labels {
    label = "course"
    value = "ssed-updated"
  }
}
output "app_url" {
  value = "http://127.0.0.1:18080"
}

