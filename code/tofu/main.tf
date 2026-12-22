locals {
  stack_name   = "code"
  compose_path = "code/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_CODE_SERVER_PASSWORD", value = var.HPI_CODE_SERVER_PASSWORD },
  ])
}
