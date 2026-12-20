# Assets

Snipe-IT asset management with MariaDB.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_snipe_app_key` | Password | Snipe-IT application key, base64-encoded without the `base64:` prefix (Compose adds it). |
| `hpi_snipe_db` | Username and Password | MariaDB application credentials. |

## Setup

Go to `<https://assets.[YOUR_DOMAIN]>`

1. Create Database Tables.
2. Create User:
   - Name: `HomePi Assets`
   - Check Generate auto-incrementing asset tags
   - Email domain: `[yourdomain.com]`
