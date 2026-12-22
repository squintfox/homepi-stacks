locals {
  stack_name   = "wealth"
  compose_path = "wealth/docker-compose.yml"
  environment = sensitive([
    { name = "WEALTHFOLIO_PASSWORD_HASH", value = var.WEALTHFOLIO_PASSWORD_HASH },
    { name = "WEALTHFOLIO_SECRET_KEY", value = var.WEALTHFOLIO_SECRET_KEY },
  ])
}
