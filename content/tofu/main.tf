locals {
  stack_name   = "content"
  compose_path = "content/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_RADARR_APIKEY", value = var.HPI_RADARR_APIKEY },
    { name = "HPI_SONARR_APIKEY", value = var.HPI_SONARR_APIKEY },
    { name = "HPI_LIDARR_APIKEY", value = var.HPI_LIDARR_APIKEY },
    { name = "HPI_WHISPARR_APIKEY", value = var.HPI_WHISPARR_APIKEY },
    { name = "HPI_PROWLARR_APIKEY", value = var.HPI_PROWLARR_APIKEY },
  ])
}
