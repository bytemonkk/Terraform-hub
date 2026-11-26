locals {
  common_labels = {
    project    = "Terraform-hub"
    managed_by = "terraform"
  }
}

resource "docker_image" "nginx" {
  name         = var.image_name
  keep_locally = var.keep_image_locally
}

resource "docker_container" "web_server" {
  for_each = var.web_servers

  name  = each.value.container_name
  image = docker_image.nginx.image_id

  ports {
    internal = each.value.internal_port
    external = each.value.external_port
    ip       = "127.0.0.1"
  }

  restart = "unless-stopped"

  dynamic "labels" {
    for_each = merge(local.common_labels, {
      environment = each.value.environment
    })

    content {
      label = labels.key
      value = labels.value
    }
  }
}