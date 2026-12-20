# Certificates

ACME certificate issuance using acme.sh and deSEC.

## Docker config prerequisite

Before deploying the stack, create a Docker Swarm config in Portainer:

1. Select the Swarm environment, open **Configs**, and choose **Add config**.
2. Name it `certificates_acme_domain_list`.
3. Enter one certificate domain per line, without leading or trailing spaces.
   Blank lines and lines beginning with `#` are ignored. For example:

   ```text
   example.com
   sub.example.com
   ```

4. Create the config, then deploy the stack. The Compose file references this
   config as external, so it must already exist in the Swarm.

## Vaultwarden items

None are mapped for this stack. Its deSEC token is a shared Docker secret,
not a Vaultwarden item; see the [shared prerequisites](../README.md#shared-secret-prerequisites).
