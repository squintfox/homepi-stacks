locals {
  stack_name   = "clone"
  compose_path = "clone/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_CLONE_SOURCE_PATH", value = var.HPI_CLONE_SOURCE_PATH },
    { name = "HPI_CLONE_DESTINATION_PATH", value = var.HPI_CLONE_DESTINATION_PATH },
    { name = "HPI_CLONE_SFTP_HOST", value = var.HPI_CLONE_SFTP_HOST },
    { name = "HPI_CLONE_SFTP_PORT", value = var.HPI_CLONE_SFTP_PORT },
    { name = "HPI_CLONE_SFTP_USERNAME", value = var.HPI_CLONE_SFTP_USERNAME },
    { name = "HPI_CLONE_SFTP_PASSWORD", value = var.HPI_CLONE_SFTP_PASSWORD },
  ])
}
