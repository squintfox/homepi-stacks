terraform_binary              = "tofu"
terragrunt_version_constraint = ">= 1.2.4, < 1.3.0"

terraform {
  no_dot_terragrunt_cache = true
}

generate "shared" {
  path      = "shared.generated.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<-EOF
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

        state {
          method = method.aes_gcm.tfstate
        }
      }
    }

    provider "portainer" {
      endpoint = "https://manage$${var.HPI_HOSTNAME_SUFFIX}.$${var.HPI_DNS_DOMAIN}:$${var.HPI_HTTPS_PORT}"
      api_key  = var.HPI_PORTAINER_TOKEN
    }

    variable "HPI_PORTAINER_TOKEN" {
      description = "Portainer API key (generate under User > API keys)"
      type        = string
      sensitive   = true
    }
    variable "HPI_DNS_DOMAIN" {
      type = string
    }
    variable "HPI_HOSTNAME_SUFFIX" {
      type = string
    }
    variable "HPI_HTTPS_PORT" {
      type = string
    }
    variable "HPI_STACKS_REPO_URL" {
      type = string
    }
    variable "HPI_LOCAL_DATA_PATH" {
      type = string
    }
    variable "HPI_TFSTATE_PASSPHRASE" {
      type      = string
      sensitive = true
    }
    variable "HPI_LOCAL_IP_ADDRESS" {
      type = string
    }
    variable "HPI_DESEC_TOKEN" {
      type      = string
      sensitive = true
    }
    variable "HPI_TIME_ZONE" {
      type = string
    }
    variable "HPI_APP_UID" {
      type = string
    }
    variable "HPI_APP_GID" {
      type = string
    }
  EOF
}

generate "portainer_stack" {
  path      = "portainer_stack.generated.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<-EOF
    locals {
      stack_environment = concat(
        [
          { name = "HPI_LOCAL_DATA_PATH", value = var.HPI_LOCAL_DATA_PATH },
          { name = "HPI_DNS_DOMAIN", value = var.HPI_DNS_DOMAIN },
          { name = "HPI_HOSTNAME_SUFFIX", value = var.HPI_HOSTNAME_SUFFIX },
          { name = "HPI_HTTPS_PORT", value = var.HPI_HTTPS_PORT },
          { name = "HPI_LOCAL_IP_ADDRESS", value = var.HPI_LOCAL_IP_ADDRESS },
          { name = "HPI_DESEC_TOKEN", value = var.HPI_DESEC_TOKEN },
          { name = "HPI_TIME_ZONE", value = var.HPI_TIME_ZONE },
          { name = "HPI_APP_UID", value = var.HPI_APP_UID },
          { name = "HPI_APP_GID", value = var.HPI_APP_GID },
        ],
        local.environment
      )
    }

    data "portainer_environment" "swarm" {
      name = "local-swarm"
    }

    resource "portainer_stack" "${basename(dirname(get_terragrunt_dir()))}" {
      name            = local.stack_name
      deployment_type = "swarm"
      method          = "repository"
      endpoint_id     = data.portainer_environment.swarm.id

      repository_url            = var.HPI_STACKS_REPO_URL
      repository_reference_name = "refs/heads/release"
      file_path_in_repository   = local.compose_path

      git_repository_authentication = false
      prune                         = true
      stack_webhook                 = true

      dynamic "env" {
        for_each = local.stack_environment
        content {
          name  = env.value.name
          value = env.value.value
        }
      }

      lifecycle {
        ignore_changes = [repository_reference_name]

        precondition {
          condition     = alltrue([for item in local.stack_environment : item.value != null])
          error_message = "Stack environment values must not be null."
        }
      }
    }
  EOF
}
