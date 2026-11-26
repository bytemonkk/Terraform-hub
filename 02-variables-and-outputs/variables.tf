variable "image_name" {
  description = "Docker image used by the web servers"
  type        = string
  default     = "nginx:alpine"

  validation {
    condition     = length(trimspace(var.image_name)) > 0
    error_message = "Docker image name must not be empty."
  }
}

variable "keep_image_locally" {
  description = "Retain the Docker image after infrastructure destruction"
  type        = bool
  default     = true
}

variable "web_servers" {
  description = "Configuration of individual web servers"

  type = map(object({
    container_name = string
    external_port  = number
    internal_port  = number
    environment    = string
  }))

  validation {
    condition = alltrue([
      for server in values(var.web_servers) :
      server.external_port >= 1024 &&
      server.external_port <= 65535 &&
      floor(server.external_port) == server.external_port &&
      server.internal_port >= 1 &&
      server.internal_port <= 65535 &&
      floor(server.internal_port) == server.internal_port
    ])

    error_message = "All web servers must have valid integer port numbers."
  }

  validation {
    condition = length(distinct([
      for server in values(var.web_servers) :
      server.external_port
    ])) == length(var.web_servers)

    error_message = "Each web server must have a unique external port."
  }

  validation {
    condition = length(distinct([
      for server in values(var.web_servers) :
      server.container_name
    ])) == length(var.web_servers)

    error_message = "Each web server must have a unique container name."
  }

  validation {
    condition = alltrue([
      for server in values(var.web_servers) :
      can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]*$", server.container_name))
    ])

    error_message = "All container names must be valid Docker container names."
  }

  validation {
    condition = alltrue([
      for server in values(var.web_servers) :
      contains(["development", "testing", "production"], server.environment)
    ])

    error_message = "Environment must be development, testing or production."
  }
}
