locals {
  stack_name   = "remote-access"
  compose_path = "remote-access/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_TAILSCALE_AUTHKEY", value = var.HPI_TAILSCALE_AUTHKEY },
    { name = "HPI_SUBNET", value = var.HPI_SUBNET },
  ])
}
