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
