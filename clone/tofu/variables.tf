variable "HPI_PORTAINER_TOKEN" {
  type      = string
  sensitive = true
}
variable "HPI_TFSTATE_PASSPHRASE" {
  type      = string
  sensitive = true
}
variable "HPI_STACKS_REPO_URL" {
  type = string
}
variable "HPI_HOSTNAME_SUFFIX" {
  type = string
}
variable "HPI_DNS_DOMAIN" {
  type = string
}
variable "HPI_HTTPS_PORT" {
  type = string
}
variable "HPI_LOCAL_DATA_PATH" {
  type = string
}
variable "HPI_APP_UID" {
  type = string
}
variable "HPI_APP_GID" {
  type = string
}
variable "HPI_CLONE_SOURCE_PATH" {
  type = string
}
variable "HPI_CLONE_DESTINATION_PATH" {
  type = string
}
variable "HPI_CLONE_SFTP_HOST" {
  type = string
}
variable "HPI_CLONE_SFTP_PORT" {
  type = string
}
variable "HPI_CLONE_SFTP_USERNAME" {
  type = string
}
variable "HPI_CLONE_SFTP_PASSWORD" {
  type      = string
  sensitive = true
}