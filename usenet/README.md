# Usenet

SABnzbd routed through a Gluetun Proton VPN connection.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_protonvpn_usenet_private_key` | Password | Proton VPN WireGuard private key for this Gluetun instance. |

Use a distinct Proton VPN key from the one used by the `torrent` stack.
This is a standalone Compose stack, not a Swarm stack in order to be compatible with gluetun networking.
