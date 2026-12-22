# Git

Gitea with PostgreSQL.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_gitea_db` | Username and Password | PostgreSQL credentials. |
| `hpi_gitea_runner_token` | Password | Gitea Actions runner registration token. |

Configtool passes the username to both Gitea and PostgreSQL. For an existing
database, set the vault username to its existing PostgreSQL role (previously
`gitea` by default); changing this setting does not rename that role.

## Actions runner

Create a runner registration token in Gitea under Site Administration > Actions
> Runners, or under a repository's Settings > Actions > Runners. Store it in
the Vaultwarden item above before loading this stack. The runner is registered
for the token's scope and its credentials persist in `gitea/runner`; protect
that directory as a secret.
