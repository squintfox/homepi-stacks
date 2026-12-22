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
# this strips the suffix for the OIDC provider port if it's the default HTTPS port 443, because
# Keycloak doesn't expect the default HTTPS port to be included in the URL
locals {
  semaphore_oidc_provider_port_suffix = var.HPI_HTTPS_PORT == "443" ? "" : ":${var.HPI_HTTPS_PORT}"
}

# EDIT: 
resource "portainer_stack" "deploy" {
  # EDIT: 
  name            = "deploy"
  deployment_type = "swarm"
  method          = "repository"
  endpoint_id     = data.portainer_environment.swarm.id

  repository_url            = var.HPI_STACKS_REPO_URL
  repository_reference_name = "refs/heads/release"
  # EDIT: 
  file_path_in_repository   = "deploy/docker-compose.yml"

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
    name  = "SEMAPHORE_OIDC_PROVIDER_PORT_SUFFIX"
    value = local.semaphore_oidc_provider_port_suffix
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
    name  = "SEMAPHORE_DB_DATABASE"
    value = var.SEMAPHORE_DB_DATABASE
  }
  env {
    name  = "SEMAPHORE_DB_USERNAME"
    value = var.SEMAPHORE_DB_USERNAME
  }
  env {
    name  = "SEMAPHORE_DB_PASSWORD"
    value = var.SEMAPHORE_DB_PASSWORD
  }
  env {
    name  = "SEMAPHORE_ACCESS_KEY"
    value = var.SEMAPHORE_ACCESS_KEY
  }
  env {
    name  = "SEMAPHORE_OIDC_CLIENT_ID"
    value = var.SEMAPHORE_OIDC_CLIENT_ID
  }
  env {
    name  = "SEMAPHORE_OIDC_CLIENT_SECRET"
    value = var.SEMAPHORE_OIDC_CLIENT_SECRET
  }
  env {
    name  = "HPI_PRIMARY_EMAIL"
    value = var.HPI_PRIMARY_EMAIL
  }

  lifecycle {
    ignore_changes = [repository_reference_name]
  }
}

resource "terraform_data" "redeploy_trigger" {
  triggers_replace = timestamp()
}

resource "portainer_webhook_execute" "redeploy" {
  stack_id = portainer_stack.deploy.webhook_id

  lifecycle {
    replace_triggered_by = [terraform_data.redeploy_trigger]
  }
}
