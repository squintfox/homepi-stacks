variable "SPEEDTEST_APP_KEY" {
  type      = string
  sensitive = true
}

variable "SPEEDTEST_DB_DATABASE" {
  type = string
}

variable "SPEEDTEST_DB_USERNAME" {
  type = string
}

variable "SPEEDTEST_DB_PASSWORD" {
  type      = string
  sensitive = true
}

variable "BESZEL_AGENT_PASSWORD" {
  type      = string
  sensitive = true
}
