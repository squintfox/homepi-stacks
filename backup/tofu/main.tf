locals {
  stack_name   = "backup"
  compose_path = "backup/docker-compose.yml"
  environment = sensitive([
    { name = "PLUTON_ENCRYPTION_KEY", value = var.PLUTON_ENCRYPTION_KEY },
    { name = "PLUTON_ADMIN_USERNAME", value = var.PLUTON_ADMIN_USERNAME },
    { name = "PLUTON_ADMIN_PASSWORD", value = var.PLUTON_ADMIN_PASSWORD },
  ])
}
