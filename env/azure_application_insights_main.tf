# Application Insights
resource "azurerm_application_insights" "app_insights" {
  count               = var.enable_application_insights ? 1 : 0
  name                = var.application_insights_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  workspace_id        = azurerm_log_analytics_workspace.containerapps_log_workspace[0].id
  application_type    = var.application_insights_type
  lifecycle {
    ignore_changes = [tags]
  }
}
