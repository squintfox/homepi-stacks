locals {
  stack_name   = "git"
  compose_path = "git/docker-compose.yml"
  environment = sensitive([
    { name = "GITEA_DATABASE_USERNAME", value = var.GITEA_DATABASE_USERNAME },
    { name = "GITEA_DATABASE_PASSWORD", value = var.GITEA_DATABASE_PASSWORD },
    { name = "GITEA_RUNNER_REGISTRATION_TOKEN", value = var.GITEA_RUNNER_REGISTRATION_TOKEN },
  ])
}
