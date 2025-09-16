# Storage Account
resource "azurerm_storage_account" "containerapps_storage" {
  count                           = var.enable_storage_account ? 1 : 0
  name                            = var.storage_account_name
  resource_group_name             = data.azurerm_resource_group.rg.name
  location                        = data.azurerm_resource_group.rg.location
  account_tier                    = var.storage_account_tier
  account_replication_type        = var.storage_account_replication_type
  public_network_access_enabled   = var.storage_account_public_network_access_enabled
  allow_nested_items_to_be_public = var.storage_account_allow_nested_items_to_be_public
  shared_access_key_enabled       = var.storage_account_shared_access_key_enabled
  min_tls_version                 = var.storage_account_min_tls_version
  lifecycle {
    ignore_changes = [tags]
  }

  # Blob properties
  blob_properties {
    versioning_enabled       = var.storage_account_blob_properties.versioning_enabled
    change_feed_enabled      = var.storage_account_blob_properties.change_feed_enabled
    default_service_version  = var.storage_account_blob_properties.default_service_version
    last_access_time_enabled = var.storage_account_blob_properties.last_access_time_enabled

    dynamic "container_delete_retention_policy" {
      for_each = var.storage_account_blob_properties.container_delete_retention_policy != null ? [var.storage_account_blob_properties.container_delete_retention_policy] : []
      content {
        days = container_delete_retention_policy.value.days
      }
    }

    dynamic "delete_retention_policy" {
      for_each = var.storage_account_blob_properties.delete_retention_policy != null ? [var.storage_account_blob_properties.delete_retention_policy] : []
      content {
        days = delete_retention_policy.value.days
      }
    }
  }

  # Network rules
  network_rules {
    default_action             = var.storage_account_network_rules.default_action
    bypass                     = var.storage_account_network_rules.bypass
    ip_rules                   = var.storage_account_network_rules.ip_rules
    virtual_network_subnet_ids = var.storage_account_network_rules.virtual_network_subnet_ids
  }
}

# Storage Containers
resource "azurerm_storage_container" "containers" {
  count                 = var.enable_storage_account ? length(var.storage_account_containers) : 0
  name                  = var.storage_account_containers[count.index].name
  storage_account_id    = azurerm_storage_account.containerapps_storage[0].id
  container_access_type = var.storage_account_containers[count.index].container_access_type

  depends_on = [azurerm_storage_account.containerapps_storage]
}

# Storage Queues
resource "azurerm_storage_queue" "queues" {
  count                = var.enable_storage_account ? length(var.storage_account_queues) : 0
  name                 = var.storage_account_queues[count.index]
  storage_account_name = azurerm_storage_account.containerapps_storage[0].name

  depends_on = [azurerm_storage_account.containerapps_storage]
}

# Storage Tables
resource "azurerm_storage_table" "tables" {
  count                = var.enable_storage_account ? length(var.storage_account_tables) : 0
  name                 = var.storage_account_tables[count.index]
  storage_account_name = azurerm_storage_account.containerapps_storage[0].name

  depends_on = [azurerm_storage_account.containerapps_storage]
}

# File Shares
resource "azurerm_storage_share" "file_shares" {
  count              = var.enable_storage_account ? length(var.storage_account_file_shares) : 0
  name               = var.storage_account_file_shares[count.index].name
  storage_account_id = azurerm_storage_account.containerapps_storage[0].id
  quota              = var.storage_account_file_shares[count.index].quota

  depends_on = [azurerm_storage_account.containerapps_storage]
}
