locals {
  stack_name   = "usenet"
  compose_path = "usenet/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_PROTONVPN_PRIVATE_KEY", value = var.HPI_PROTONVPN_PRIVATE_KEY },
  ])
}
