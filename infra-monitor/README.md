# Infrastructure monitoring

Zabbix server, web interface and agent with MariaDB.

## Vaultwarden items

See the [shared prerequisites](../README.md#shared-secret-prerequisites).

| Item | Login field | Value |
| --- | --- | --- |
| `hpi_zabbix_db` | Username and Password | MariaDB credentials. The password is also used as the MariaDB root password by this Compose file. |
