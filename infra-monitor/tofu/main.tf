locals {
  stack_name   = "infra-monitor"
  compose_path = "infra-monitor/docker-compose.yml"
  environment = sensitive([
    { name = "ZABBIX_DB_DATABASE", value = var.ZABBIX_DB_DATABASE },
    { name = "ZABBIX_DB_USERNAME", value = var.ZABBIX_DB_USERNAME },
    { name = "ZABBIX_DB_PASSWORD", value = var.ZABBIX_DB_PASSWORD },
  ])
}
