# Monitor

Beszel, Speedtest Tracker, PostgreSQL and Loggifly.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_speedtest_app_key` | Password | Speedtest application key. |
| `hpi_speedtest_db` | Username and Password | PostgreSQL credentials. |
| `hpi_beszel_agent` | Password | Beszel hub public key for the agent. |

Generate the Speedtest application key on the HomePi:

```bash
openssl rand -base64 32
```

Save the output in the Password field of `hpi_speedtest_app_key` without a
`base64:` prefix; Compose adds it. Back up the key securely: changing it can
make existing encrypted data unreadable.

The Beszel public key is available after creating a system in the hub. For
bootstrap, the HomePi setup guide describes seeding a temporary value, then
replacing it with the public key and running the loader again.
