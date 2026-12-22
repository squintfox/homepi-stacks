locals {
  stack_name   = "dns-tls-proxy"
  compose_path = "dns-tls-proxy/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_PRIMARY_EMAIL", value = var.HPI_PRIMARY_EMAIL },
  ])
}
