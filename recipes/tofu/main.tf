locals {
  stack_name   = "recipes"
  compose_path = "recipes/docker-compose.yml"
  environment = sensitive([
    { name = "RECIPES_DB_DATABASE", value = var.RECIPES_DB_DATABASE },
    { name = "RECIPES_DB_USERNAME", value = var.RECIPES_DB_USERNAME },
    { name = "RECIPES_DB_PASSWORD", value = var.RECIPES_DB_PASSWORD },
    { name = "OPENAI_API_KEY", value = var.OPENAI_API_KEY },
    { name = "RECIPES_OPENID_CLIENT_USERNAME", value = var.RECIPES_OPENID_CLIENT_USERNAME },
    { name = "RECIPES_OPENID_CLIENT_SECRET", value = var.RECIPES_OPENID_CLIENT_SECRET },
  ])
}
