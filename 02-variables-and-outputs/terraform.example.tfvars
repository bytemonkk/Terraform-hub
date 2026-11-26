# Docker image configuration
image_name         = "nginx:alpine"
keep_image_locally = true

# Individual web server configurations
web_servers = {
  development = {
    container_name = "terraform-nginx-lab02"
    external_port  = 8085
    internal_port  = 80
    environment    = "development"
  }

  testing = {
    container_name = "terraform-nginx-lab02-1"
    external_port  = 8086
    internal_port  = 80
    environment    = "testing"
  }

  production = {
    container_name = "terraform-nginx-lab02-prod"
    external_port  = 8087
    internal_port  = 80
    environment    = "production"
  }
}
