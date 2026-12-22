variable "ACTUAL_BUDGET_SYNC_ID" {
  type = string
}

variable "ACTUAL_BUDGET_PASSWORD" {
  type      = string
  sensitive = true
}

variable "ACTUAL_API_PASSWORD" {
  type      = string
  sensitive = true
}

variable "ACTUAL_OPENID_CLIENT_USERNAME" {
  type = string
}

variable "ACTUAL_OPENID_CLIENT_SECRET" {
  type      = string
  sensitive = true
}
