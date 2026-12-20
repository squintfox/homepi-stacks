# Git

Gitea with PostgreSQL.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_gitea_db` | Username and Password | PostgreSQL credentials. |

Configtool passes the username to both Gitea and PostgreSQL. For an existing
database, set the vault username to its existing PostgreSQL role (previously
`gitea` by default); changing this setting does not rename that role.
