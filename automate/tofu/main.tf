locals {
  stack_name   = "automate"
  compose_path = "automate/docker-compose.yml"
  environment = sensitive([
    { name = "HOMEASSISTANT_DB_DATABASE", value = var.HOMEASSISTANT_DB_DATABASE },
    { name = "HOMEASSISTANT_DB_USERNAME", value = var.HOMEASSISTANT_DB_USERNAME },
    { name = "HOMEASSISTANT_DB_PASSWORD", value = var.HOMEASSISTANT_DB_PASSWORD },
  ])
}
