# Clone

Copies local data to an SFTP destination using rclone.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_clone_sftp` | Username and Password | Destination SFTP account credentials. |

Also configure the source and destination paths and SFTP host/port in the stack's
Configtool settings. The default SFTP host is empty and must be set.
