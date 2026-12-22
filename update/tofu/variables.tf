variable "HPI_PRIMARY_EMAIL" {
  type = string
}

variable "HPI_WHATSUPDOCKER_USERNAME" {
  type = string
}

variable "HPI_WHATSUPDOCKER_PASSWORD" {
  type      = string
  sensitive = true
}

variable "SHEPHERD_REGISTRY_USERNAME" {
  type = string
}

variable "SHEPHERD_REGISTRY_PASSWORD" {
  type      = string
  sensitive = true
}
