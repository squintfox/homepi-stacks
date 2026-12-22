locals {
  stack_name   = "certificates"
  compose_path = "certificates/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_PRIMARY_EMAIL", value = var.HPI_PRIMARY_EMAIL },
  ])
}
