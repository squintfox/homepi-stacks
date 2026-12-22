variable "SEMAPHORE_DB_DATABASE" {
  type = string
}

variable "SEMAPHORE_DB_USERNAME" {
  type = string
}

variable "SEMAPHORE_DB_PASSWORD" {
  type = string
}

variable "SEMAPHORE_ACCESS_KEY" {
  type = string
}

variable "SEMAPHORE_OIDC_CLIENT_ID" {
  type      = string
  sensitive = true
}

variable "SEMAPHORE_OIDC_CLIENT_SECRET" {
  type      = string
  sensitive = true
}

variable "HPI_PRIMARY_EMAIL" {
  type = string
}
