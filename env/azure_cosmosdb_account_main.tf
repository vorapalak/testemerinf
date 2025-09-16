# Cosmos DB Account
resource "azurerm_cosmosdb_account" "cosmo_db" {
  count                         = var.enable_cosmos_db ? 1 : 0
  name                          = var.cosmos_db_name
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.rg.name
  offer_type                    = var.cosmos_db_offer_type
  kind                          = var.cosmos_db_kind
  public_network_access_enabled = var.cosmos_db_public_network_access_enabled
  lifecycle {
    ignore_changes = [tags, public_network_access_enabled]
  }
  ip_range_filter = var.cosmos_db_ip_range_filter

  # Identity block
  identity {
    type = "UserAssigned"
    identity_ids = [
      data.azurerm_user_assigned_identity.umi.id
    ]
  }

  # Dynamic capabilities block
  dynamic "capabilities" {
    for_each = var.cosmos_db_capabilities
    content {
      name = capabilities.value
    }
  }

  # Dynamic geo_location block - use variable if provided, otherwise use single location
  dynamic "geo_location" {
    for_each = length(var.cosmos_db_geo_locations) > 0 ? var.cosmos_db_geo_locations : [
      {
        location          = var.location
        failover_priority = 0
        zone_redundant    = false
      }
    ]
    content {
      location          = geo_location.value.location
      failover_priority = geo_location.value.failover_priority
      zone_redundant    = geo_location.value.zone_redundant
    }
  }

  # Consistency policy
  consistency_policy {
    consistency_level       = var.cosmos_db_consistency_policy.consistency_level
    max_interval_in_seconds = var.cosmos_db_consistency_policy.max_interval_in_seconds
    max_staleness_prefix    = var.cosmos_db_consistency_policy.max_staleness_prefix
  }

  # Backup policy
  backup {
    type                = var.cosmos_db_backup.type
    interval_in_minutes = var.cosmos_db_backup.interval_in_minutes
    retention_in_hours  = var.cosmos_db_backup.retention_in_hours
    storage_redundancy  = var.cosmos_db_backup.storage_redundancy
  }
}

resource "azurerm_cosmosdb_mongo_database" "cosmo_mongo_db" {
  count               = var.enable_cosmos_db ? 1 : 0
  name                = var.cosmo_mongo_db_name
  resource_group_name = azurerm_cosmosdb_account.cosmo_db[0].resource_group_name
  account_name        = azurerm_cosmosdb_account.cosmo_db[0].name
}
