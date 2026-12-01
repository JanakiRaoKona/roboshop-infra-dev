module "component" {
  for_each      = var.components
  source        = "../../terraform-roboshop-component"
  project       = var.project
  environment   = var.environment
  component     = each.key
  rule_priority = each.value.rule_priority
  app_version   = each.value.app_version
}
