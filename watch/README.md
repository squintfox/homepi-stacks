# Watch

Plex and Jellyfin media servers.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_plex_claim` | Password | Plex server claim token. |

Get a token from [Plex](https://www.plex.tv/claim/) immediately before the
first deployment: claim tokens expire quickly. Configtool requires the item
and a nonempty password on every load, even after the server is claimed. A
previously used token can remain in the vault for subsequent loads, but
generate a fresh one if the server needs to be claimed again.
