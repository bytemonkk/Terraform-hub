moved {
  from = docker_container.web_server
  to   = docker_container.web_server[0]
}

moved {
  from = docker_container.web_server[0]
  to   = docker_container.web_server["development"]
}

moved {
  from = docker_container.web_server[1]
  to   = docker_container.web_server["testing"]
}
