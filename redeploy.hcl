generate "redeploy" {
  path      = "redeploy.generated.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<-EOF
    resource "terraform_data" "redeploy_trigger" {
      triggers_replace = timestamp()
    }

    resource "portainer_webhook_execute" "redeploy" {
      stack_id = portainer_stack.${basename(dirname(get_terragrunt_dir()))}.webhook_id

      lifecycle {
        replace_triggered_by = [terraform_data.redeploy_trigger]
      }
    }
  EOF
}
