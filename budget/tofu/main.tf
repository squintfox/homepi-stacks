locals {
  stack_name   = "budget"
  compose_path = "budget/docker-compose.yml"
  environment = sensitive([
    { name = "ACTUAL_BUDGET_SYNC_ID", value = var.ACTUAL_BUDGET_SYNC_ID },
    { name = "ACTUAL_BUDGET_PASSWORD", value = var.ACTUAL_BUDGET_PASSWORD },
    { name = "ACTUAL_API_PASSWORD", value = var.ACTUAL_API_PASSWORD },
    { name = "ACTUAL_OPENID_CLIENT_USERNAME", value = var.ACTUAL_OPENID_CLIENT_USERNAME },
    { name = "ACTUAL_OPENID_CLIENT_SECRET", value = var.ACTUAL_OPENID_CLIENT_SECRET },
  ])
}
