# Key Vault
resource "azurerm_key_vault" "containerapps_keyvault" {
  count                           = var.enable_key_vault ? 1 : 0
  name                            = var.kv_name
  location                        = data.azurerm_resource_group.rg.location
  resource_group_name             = data.azurerm_resource_group.rg.name
  tenant_id                       = data.azurerm_client_config.current.tenant_id
  sku_name                        = var.kv_sku
  enabled_for_disk_encryption     = var.kv_enabled_for_disk_encryption
  enabled_for_deployment          = var.kv_enabled_for_deployment
  enabled_for_template_deployment = var.kv_enabled_for_template_deployment
  enable_rbac_authorization       = var.kv_enable_rbac_authorization
  purge_protection_enabled        = var.kv_purge_protection_enabled
  soft_delete_retention_days      = var.kv_soft_delete_retention_days
  lifecycle {
    ignore_changes = [tags]
  }
  public_network_access_enabled = var.kv_public_network_access_enabled

  # Network access rules
  network_acls {
    default_action = var.kv_network_access_default_action
    bypass         = var.kv_network_access_bypass
  }

  # Default access policy for current client (only if RBAC is not enabled)
  # dynamic "access_policy" {
  #   for_each = var.kv_enable_rbac_authorization ? [] : [1]
  #   content {
  #     tenant_id = data.azurerm_client_config.current.tenant_id
  #     object_id = data.azurerm_client_config.current.object_id

  #     key_permissions         = var.kv_default_key_permissions
  #     secret_permissions      = var.kv_default_secret_permissions
  #     certificate_permissions = var.kv_default_certificate_permissions
  #   }
  # }

  # Additional access policies
  # dynamic "access_policy" {
  #   for_each = var.kv_enable_rbac_authorization ? [] : var.kv_access_policies
  #   content {
  #     tenant_id               = access_policy.value.tenant_id
  #     object_id               = access_policy.value.object_id
  #     key_permissions         = access_policy.value.key_permissions
  #     secret_permissions      = access_policy.value.secret_permissions
  #     certificate_permissions = access_policy.value.certificate_permissions
  #     storage_permissions     = access_policy.value.storage_permissions
  #   }
  # }
}
