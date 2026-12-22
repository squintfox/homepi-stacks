terraform {
  required_providers {
    portainer = {
      source  = "portainer/portainer"
      version = "~> 1.0"
    }
  }

  encryption {
    key_provider "pbkdf2" "tfstate" {
      passphrase = var.HPI_TFSTATE_PASSPHRASE
    }

    method "aes_gcm" "tfstate" {
      keys = key_provider.pbkdf2.tfstate
    }

    method "unencrypted" "migrate" {}

    state {
      method = method.aes_gcm.tfstate

      fallback {
        method = method.unencrypted.migrate
      }
    }
  }
}

provider "portainer" {
  endpoint = "https://manage${var.HPI_HOSTNAME_SUFFIX}.${var.HPI_DNS_DOMAIN}:${var.HPI_HTTPS_PORT}"
  api_key  = var.HPI_PORTAINER_TOKEN
}

data "portainer_environment" "swarm" {
  name = "local-swarm"
}

# EDIT: 
resource "portainer_stack" "recipes" {
  # EDIT: 
  name            = "recipes"
  deployment_type = "swarm"
  method          = "repository"
  endpoint_id     = data.portainer_environment.swarm.id

  repository_url            = var.HPI_STACKS_REPO_URL
  repository_reference_name = "refs/heads/release"
  # EDIT: 
  file_path_in_repository   = "recipes/docker-compose.yml"

  git_repository_authentication = false
  prune                         = true
  stack_webhook                 = true

  env {
    name  = "HPI_LOCAL_DATA_PATH"
    value = var.HPI_LOCAL_DATA_PATH
  }
  env {
    name  = "HPI_DNS_DOMAIN"
    value = var.HPI_DNS_DOMAIN
  }
  env {
    name  = "HPI_HOSTNAME_SUFFIX"
    value = var.HPI_HOSTNAME_SUFFIX
  }
  env {
    name  = "HPI_HTTPS_PORT"
    value = var.HPI_HTTPS_PORT
  }
  env {
    name  = "HPI_LOCAL_IP_ADDRESS"
    value = var.HPI_LOCAL_IP_ADDRESS
  }

  # /required

  env {
    name  = "HPI_DESEC_TOKEN"
    value = var.HPI_DESEC_TOKEN
  }
  env {
    name  = "HPI_TIME_ZONE"
    value = var.HPI_TIME_ZONE
  }
  env {
    name  = "HPI_APP_UID"
    value = var.HPI_APP_UID
  }
  env {
    name  = "HPI_APP_GID"
    value = var.HPI_APP_GID
  }
  env {
    name  = "RECIPES_DB_DATABASE"
    value = var.RECIPES_DB_DATABASE
  }
  env {
    name  = "RECIPES_DB_USERNAME"
    value = var.RECIPES_DB_USERNAME
  }
  env {
    name  = "RECIPES_DB_PASSWORD"
    value = var.RECIPES_DB_PASSWORD
  }
  env {
    name  = "OPENAI_API_KEY"
    value = var.OPENAI_API_KEY
  }
  env {
    name  = "RECIPES_OPENID_CLIENT_USERNAME"
    value = var.RECIPES_OPENID_CLIENT_USERNAME
  }
  env {
    name  = "RECIPES_OPENID_CLIENT_SECRET"
    value = var.RECIPES_OPENID_CLIENT_SECRET
  }
  
  lifecycle {
    ignore_changes = [repository_reference_name]
  }
}

resource "terraform_data" "redeploy_trigger" {
  triggers_replace = timestamp()
}

resource "portainer_webhook_execute" "redeploy" {
  stack_id = portainer_stack.recipes.webhook_id

  lifecycle {
    replace_triggered_by = [terraform_data.redeploy_trigger]
  }
}
