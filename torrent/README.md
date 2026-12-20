# Torrent

Gluetun, qBittorrent, its port updater and qui.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_protonvpn_torrent_private_key` | Password | Proton VPN WireGuard private key for this Gluetun instance. |
| `hpi_gluetun_apikey` | Password | Gluetun control API key used by the port updater. |
| `hpi_qbittorrent_apikey` | Password | qBittorrent Web UI API key used by the port updater. |

Use a distinct Proton VPN key from the one used by the `usenet` stack.
This is a standalone Compose stack, not a Swarm stack in order to be compatible with gluetun networking.
Configtool looks up all three items during load, including the qBittorrent key
that may need to be obtained after initial application setup.

## Setup

- Standalone Compose stack (gluetun + qbittorrent). Requires:
    - a Portainer environment named `local-standalone` (Docker Standalone, same node as the swarm)
    - `webproxy-backend` network created with `--attachable`
- generate a WireGuard config file in Proton VPN
    - add its private key to the vault item above
- qbittorrent admin password is in the container logs
- verify the VPN: `docker exec <qbittorrent> curl -s https://ipinfo.io` should show a Proton IP
