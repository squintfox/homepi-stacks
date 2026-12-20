# HomePi stacks

Each stack directory documents its Vaultwarden items. The core stacks are in
[`homepi/hpi-stacks`](../homepi/hpi-stacks/); see the
[HomePi setup guide](../homepi/README.md) for bootstrap and loading.

## Shared secret prerequisites

- The example Configtool configuration looks for Vaultwarden **login** items in
  the `homepi` folder. Use the folder configured in your own
  `homepi_secrets.vault` namespace instead if different. Item names must match
  the names in each stack's README.
- Configtool reads the login **Username** when the configuration key contains
  `username`; otherwise it reads the login **Password**. A missing item or
  empty required password fails secret resolution. Even when a service
  feature is optional, a mapped item is still looked up when that stack's
  configuration is loaded. User overrides can change these mappings.
- Base configuration also uses Docker Swarm secrets, **not Vaultwarden
  items**: `hpi_desec_token`, `hpi_portainer_token`, `hpi_vault_token`
  (the Vaultwarden master password), and `hpi_tfstate_passphrase`.
- Configure the Vaultwarden account email, URL, and folder in the configtool base user
  configuration.
- The loader reads each enabled stack's Configtool mapping
  before migration or deployment, including stacks whose deployment is
  skipped. Populate the applicable items before loading.
