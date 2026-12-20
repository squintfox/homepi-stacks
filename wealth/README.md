# Wealth

Wealthfolio finance tracking.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_wealthfolio` | Password | Wealthfolio authentication **password hash**, not a plaintext password. |
| `hpi_wealthfolio_secret_key` | Password | Wealthfolio secret key. |

Generate the authentication hash with the `argon2` CLI and OpenSSL:

```bash
read -r -s -p "Wealthfolio password: " WF_PASSWORD
printf '\n'
printf '%s' "$WF_PASSWORD" | argon2 "$(openssl rand -hex 16)" -id -e
unset WF_PASSWORD
```

Save the complete output, including every `$`, in the Password field of
`hpi_wealthfolio`. Log in with the original password, not the hash. See the
[Wealthfolio configuration reference](https://wealthfolio.app/docs/guide/self-hosting/configuration/).

Generate the secret key on the HomePi:

```bash
openssl rand -base64 32
```

Save the output in the Password field of `hpi_wealthfolio_secret_key` and back
it up securely. Losing it makes stored encrypted secrets inaccessible.
