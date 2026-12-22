locals {
  stack_name   = "assets"
  compose_path = "assets/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_PRIMARY_EMAIL", value = var.HPI_PRIMARY_EMAIL },
    { name = "SNIPE_APP_KEY", value = var.SNIPE_APP_KEY },
    { name = "SNIPE_DB_DATABASE", value = var.SNIPE_DB_DATABASE },
    { name = "SNIPE_DB_USERNAME", value = var.SNIPE_DB_USERNAME },
    { name = "SNIPE_DB_PASSWORD", value = var.SNIPE_DB_PASSWORD },
  ])
}
