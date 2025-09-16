resource "azurerm_private_endpoint" "containerapp_env_pe" {
  count               = (var.enable_container_app_environment && var.enable_private_endpoint_aca) ? 1 : 0
  depends_on          = [azapi_update_resource.container_app_env_public_network_access]
  name                = var.private_endpoint_name_aca
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name
  subnet_id           = data.azurerm_subnet.subnet_pe.id
  lifecycle {
    ignore_changes = [tags, private_dns_zone_group]
  }
  private_service_connection {
    name                           = "${var.private_endpoint_name_aca}-conn"
    private_connection_resource_id = azurerm_container_app_environment.containerappenv[0].id
    subresource_names              = ["managedEnvironments"]
    is_manual_connection           = false
  }
}

resource "azurerm_private_endpoint" "keyvault_pe" {
  count                         = (var.enable_key_vault && var.enable_private_endpoint_kv) ? 1 : 0
  name                          = var.private_endpoint_name_kv
  location                      = data.azurerm_resource_group.rg.location
  resource_group_name           = data.azurerm_resource_group.rg.name
  subnet_id                     = data.azurerm_subnet.subnet_pe.id
  custom_network_interface_name = "${var.private_endpoint_name_kv}-nic"
  lifecycle {
    ignore_changes = [tags, private_dns_zone_group]
  }
  private_service_connection {
    name                           = var.private_endpoint_name_kv
    private_connection_resource_id = azurerm_key_vault.containerapps_keyvault[0].id
    is_manual_connection           = false
    subresource_names              = ["vault"]
  }
}

resource "azurerm_private_endpoint" "storage_pe" {
  count               = (var.enable_storage_account && var.enable_private_endpoint_sta) ? 1 : 0
  name                = var.private_endpoint_name_storage
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  subnet_id           = data.azurerm_subnet.subnet_pe.id
  lifecycle {
    ignore_changes = [tags, private_dns_zone_group]
  }
  private_service_connection {
    name                           = "${var.private_endpoint_name_storage}-conn"
    private_connection_resource_id = azurerm_storage_account.containerapps_storage[0].id
    is_manual_connection           = false
    subresource_names              = ["blob"]

  }
}

resource "azurerm_private_endpoint" "acr_pe" {
  count               = (var.enable_container_registry && var.enable_private_endpoint_acr) ? 1 : 0
  name                = var.private_endpoint_name_acr
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  subnet_id           = data.azurerm_subnet.subnet_pe.id
  lifecycle {
    ignore_changes = [tags, private_dns_zone_group]
  }
  private_service_connection {
    name                           = "${var.private_endpoint_name_acr}-conn"
    private_connection_resource_id = azurerm_container_registry.containerapps_acr[0].id
    is_manual_connection           = false
    subresource_names              = ["registry"]
  }
}

resource "azurerm_private_endpoint" "cosmosdb_pe" {
  count               = (var.enable_cosmos_db && var.enable_private_endpoint_cdb) ? 1 : 0
  name                = var.private_endpoint_name_cosmosdb
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  subnet_id           = data.azurerm_subnet.subnet_pe.id
  lifecycle {
    ignore_changes = [tags, private_dns_zone_group]
  }
  private_service_connection {
    name                           = "${var.private_endpoint_name_cosmosdb}-conn"
    private_connection_resource_id = azurerm_cosmosdb_account.cosmo_db[0].id
    is_manual_connection           = false
    subresource_names              = ["MongoDB"]
  }
}
