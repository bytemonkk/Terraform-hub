output "container_ids" {
  description = "Container IDs indexed by server key"

  value = {
    for key, container in docker_container.web_server :
    key => container.id
  }
}

output "container_names" {
  description = "Names of all deployed containers"

  value = {
    for key, container in docker_container.web_server :
    key => container.name
  }
}

output "image_id" {
  description = "ID of the shared Docker image"
  value       = docker_image.nginx.image_id
}

output "application_urls" {
  description = "Application URLs indexed by server key"

  value = {
    for key, server in var.web_servers :
    key => "http://localhost:${server.external_port}"
  }
}

output "deployment_environment" {
  description = "Environment of each deployed server"

  value = {
    for key, server in var.web_servers :
    key => server.environment
  }
}

output "container_ips" {
  description = "Internal IP addresses of deployed containers"

  value = {
    for key, container in docker_container.web_server :
    key => container.network_data[0].ip_address
  }
}

output "total_instances" {
  description = "Total number of deployed containers"
  value       = length(docker_container.web_server)
}

output "deployment_summary" {
  description = "Detailed configuration of each deployed server"

  value = {
    for key, container in docker_container.web_server :
    key => {
      container_name = container.name
      container_id   = container.id
      ip_address     = container.network_data[0].ip_address
      external_port  = var.web_servers[key].external_port
      internal_port  = var.web_servers[key].internal_port
      application    = "http://localhost:${var.web_servers[key].external_port}"
      environment    = var.web_servers[key].environment
      image          = var.image_name
      managed_by     = local.common_labels.managed_by
    }
  }
}