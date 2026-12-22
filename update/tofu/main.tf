locals {
  stack_name   = "update"
  compose_path = "update/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_PRIMARY_EMAIL", value = var.HPI_PRIMARY_EMAIL },
    { name = "HPI_WHATSUPDOCKER_USERNAME", value = var.HPI_WHATSUPDOCKER_USERNAME },
    { name = "HPI_WHATSUPDOCKER_PASSWORD", value = var.HPI_WHATSUPDOCKER_PASSWORD },
    { name = "SHEPHERD_REGISTRY_USERNAME", value = var.SHEPHERD_REGISTRY_USERNAME },
    { name = "SHEPHERD_REGISTRY_PASSWORD", value = var.SHEPHERD_REGISTRY_PASSWORD },
  ])
}
