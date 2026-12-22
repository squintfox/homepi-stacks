locals {
  stack_name   = "watch"
  compose_path = "watch/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_PLEX_CLAIM", value = var.HPI_PLEX_CLAIM },
  ])
}
