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

## Speedtest Tracker first login

Open the Speedtest Tracker URL from the HomePi dashboard (it uses the
`speedtest` hostname). On a fresh install, sign in with the initial admin
account:

| Email | Password |
| --- | --- |
| `admin@example.com` | `password` |

Change the password after signing in: open the user menu in the top-right,
select **Profile**, and update the password and account details. These initial
credentials only apply before the account has been changed. See the
[Speedtest Tracker authentication guide](https://docs.speedtest-tracker.dev/security/authentication)
for details.

## Enable mail notifications

After signing in, open **Notifications**, add a notification using the **Mail**
channel, then choose the notification triggers and recipient address(es). For
example, select scheduled speedtest runs to receive a notification after each
successful scheduled test. See the [Mail notification
documentation](https://docs.speedtest-tracker.dev/settings/notifications/mail)
for channel details.

SMTP is already configured for this stack: Speedtest Tracker sends to the
local Mailrise service at `notify` on port `8025`, without SMTP authentication.
Mailrise forwards these messages to the `hpi` ntfy topic; it does **not** send
them to the recipient's email inbox. Subscribe to that ntfy topic to receive
the notifications.
