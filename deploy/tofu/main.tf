locals {
  stack_name   = "deploy"
  compose_path = "deploy/docker-compose.yml"
  # Keycloak omits the default HTTPS port from its issuer URL.
  semaphore_oidc_provider_port_suffix = var.HPI_HTTPS_PORT == "443" ? "" : ":${var.HPI_HTTPS_PORT}"
  environment = sensitive([
    { name = "SEMAPHORE_OIDC_PROVIDER_PORT_SUFFIX", value = local.semaphore_oidc_provider_port_suffix },
    { name = "SEMAPHORE_DB_DATABASE", value = var.SEMAPHORE_DB_DATABASE },
    { name = "SEMAPHORE_DB_USERNAME", value = var.SEMAPHORE_DB_USERNAME },
    { name = "SEMAPHORE_DB_PASSWORD", value = var.SEMAPHORE_DB_PASSWORD },
    { name = "SEMAPHORE_ACCESS_KEY", value = var.SEMAPHORE_ACCESS_KEY },
    { name = "SEMAPHORE_OIDC_CLIENT_ID", value = var.SEMAPHORE_OIDC_CLIENT_ID },
    { name = "SEMAPHORE_OIDC_CLIENT_SECRET", value = var.SEMAPHORE_OIDC_CLIENT_SECRET },
    { name = "HPI_PRIMARY_EMAIL", value = var.HPI_PRIMARY_EMAIL },
  ])
}
