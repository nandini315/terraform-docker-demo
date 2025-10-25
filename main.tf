terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.5"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"  # Windows
}

# Pull Nginx image from Docker Hub
resource "docker_image" "nginx_image" {
  name = "nginx:latest"
}

# Create a container using the pulled image
resource "docker_container" "nginx_container" {
  name  = "my-nginx"
  image = docker_image.nginx_image.name   # <-- use .name instead of .latest
  ports {
    internal = 80
    external = 8080
  }
}
