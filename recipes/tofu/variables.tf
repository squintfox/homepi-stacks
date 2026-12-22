variable "RECIPES_DB_DATABASE" {
  type = string
}

variable "RECIPES_DB_USERNAME" {
  type = string
}

variable "RECIPES_DB_PASSWORD" {
  type = string
}

variable "OPENAI_API_KEY" {
  type = string
}

variable "RECIPES_OPENID_CLIENT_USERNAME" {
  type = string
}

variable "RECIPES_OPENID_CLIENT_SECRET" {
  type      = string
  sensitive = true
}
