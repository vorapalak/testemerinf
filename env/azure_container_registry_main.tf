# Azure Container Registry
resource "azurerm_container_registry" "containerapps_acr" {
  count                         = var.enable_container_registry ? 1 : 0
  name                          = var.acr_name
  location                      = data.azurerm_resource_group.rg.location
  resource_group_name           = data.azurerm_resource_group.rg.name
  sku                           = var.acr_sku
  admin_enabled                 = var.acr_admin_enabled
  public_network_access_enabled = var.acr_public_network_access_enabled
  lifecycle {
    ignore_changes = [tags]
  }
  identity {
    type = "UserAssigned"
    identity_ids = [
      data.azurerm_user_assigned_identity.umi.id
    ]
  }
}
