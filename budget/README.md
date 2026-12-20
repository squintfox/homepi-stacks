# Budget

Actual Budget, its HTTP API, and Actual Helpers.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_actual_budget` | Username | Actual budget file sync ID, not a login username. |
| `hpi_actual_budget` | Password | Actual server password. |
| `hpi_actual_api` | Password | HTTP API key. |
| `hpi_actual_openid_client` | Username and Password | OpenID client ID and client secret, respectively. |

The sync ID is obtained from the budget file after setup; secret resolution
still looks up the item during load.
