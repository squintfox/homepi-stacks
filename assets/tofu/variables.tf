variable "HPI_PRIMARY_EMAIL" {
  type = string
}

variable "SNIPE_APP_KEY" {
  type      = string
  sensitive = true
}

variable "SNIPE_DB_DATABASE" {
  type = string
}

variable "SNIPE_DB_USERNAME" {
  type = string
}

variable "SNIPE_DB_PASSWORD" {
  type      = string
  sensitive = true
}
