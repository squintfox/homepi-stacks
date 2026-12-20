# Recipes

Mealie recipe management with PostgreSQL and Keycloak OpenID integration.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_recipes_db` | Username and Password | PostgreSQL credentials. |
| `hpi_openai_api_key` | Password | OpenAI API key. Configtool resolves this item even if the integration is not used. |
| `hpi_recipes_openid_client` | Username and Password | Keycloak client ID and client secret, respectively. |
