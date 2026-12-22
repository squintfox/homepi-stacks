locals {
  stack_name   = "torrent"
  compose_path = "torrent/docker-compose.yml"
  environment = sensitive([
    { name = "HPI_PROTONVPN_PRIVATE_KEY", value = var.HPI_PROTONVPN_PRIVATE_KEY },
    { name = "HPI_GLUETUN_APIKEY", value = var.HPI_GLUETUN_APIKEY },
    { name = "HPI_QBITTORRENT_APIKEY", value = var.HPI_QBITTORRENT_APIKEY },
  ])
}
