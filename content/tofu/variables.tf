variable "HPI_PORTAINER_TOKEN" {
  description = "Portainer API key (generate under User > API keys)"
  type        = string
  sensitive   = true
}
variable "HPI_DNS_DOMAIN" {
  type        = string
}
variable "HPI_HOSTNAME_SUFFIX" {
  type        = string
}
variable "HPI_HTTPS_PORT" {
  type        = string
}
variable "HPI_STACKS_REPO_URL" {
  type        = string
}
variable "HPI_LOCAL_DATA_PATH" {
  type        = string
}
variable "HPI_TFSTATE_PASSPHRASE" {
  type        = string
  sensitive   = true
}
variable "HPI_LOCAL_IP_ADDRESS" {
  type        = string
}

# /required

variable "HPI_DESEC_TOKEN" {
  type        = string
}
variable "HPI_TIME_ZONE" {
  type        = string
}
variable "HPI_APP_UID" {
  type        = string
}
variable "HPI_APP_GID" {
  type        = string
}
variable "HPI_RADARR_APIKEY" {
  type      = string
  sensitive = true
}
variable "HPI_SONARR_APIKEY" {
  type      = string
  sensitive = true
}
variable "HPI_LIDARR_APIKEY" {
  type      = string
  sensitive = true
}
variable "HPI_WHISPARR_APIKEY" {
  type      = string
  sensitive = true
}
variable "HPI_PROWLARR_APIKEY" {
  type      = string
  sensitive = true
}
