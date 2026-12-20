# Deploy

Semaphore automation UI with PostgreSQL and Keycloak OpenID integration.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_semaphore_db` | Username and Password | PostgreSQL credentials. |
| `hpi_semaphore_access_key` | Password | Semaphore access-key encryption key. |
| `hpi_semaphore_openid_client` | Username and Password | Keycloak client ID and client secret, respectively. |

Generate the access-key encryption key on the HomePi:

```bash
head -c32 /dev/urandom | base64
```

Save the output in the Password field of `hpi_semaphore_access_key`. This is an
encryption key, not an API token. Back it up securely; replacing it can make
existing Semaphore credentials unreadable. See the
[Semaphore documentation](https://semaphoreui.com/docs/admin-guide/installation/docker).

The Compose file also defines a bootstrap administrator password; change it
after initial setup.
