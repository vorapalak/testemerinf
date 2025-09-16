# Managed Identity
data "azurerm_user_assigned_identity" "umi" {
  name                = var.umi_name
  resource_group_name = data.azurerm_resource_group.rg.name
}
