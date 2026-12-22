variable "GITEA_DATABASE_USERNAME" {
  type = string
}

variable "GITEA_DATABASE_PASSWORD" {
  type = string
}

variable "GITEA_RUNNER_REGISTRATION_TOKEN" {
  type      = string
  sensitive = true
}
