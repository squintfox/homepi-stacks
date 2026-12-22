locals {
  stack_name   = "monitor"
  compose_path = "monitor/docker-compose.yml"
  environment = sensitive([
    { name = "SPEEDTEST_APP_KEY", value = var.SPEEDTEST_APP_KEY },
    { name = "SPEEDTEST_DB_DATABASE", value = var.SPEEDTEST_DB_DATABASE },
    { name = "SPEEDTEST_DB_USERNAME", value = var.SPEEDTEST_DB_USERNAME },
    { name = "SPEEDTEST_DB_PASSWORD", value = var.SPEEDTEST_DB_PASSWORD },
    { name = "BESZEL_AGENT_PASSWORD", value = var.BESZEL_AGENT_PASSWORD },
  ])
}
