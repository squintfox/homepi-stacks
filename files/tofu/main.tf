locals {
  stack_name   = "files"
  compose_path = "files/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_FILEBROWSER_ADMIN_PASSWORD", value = var.HPI_FILEBROWSER_ADMIN_PASSWORD },
  ])
}
