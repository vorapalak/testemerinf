# Log Analytics Workspace
resource "azurerm_log_analytics_workspace" "containerapps_log_workspace" {
  count               = var.enable_log_analytics ? 1 : 0
  name                = var.log_analytics_workspace_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  identity {
    type = "UserAssigned"
    identity_ids = [
      data.azurerm_user_assigned_identity.umi.id
    ]
  }
  sku = var.log_analytics_sku
  lifecycle {
    ignore_changes = [tags]
  }
}
