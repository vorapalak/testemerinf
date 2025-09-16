# Private DNS Zone
resource "azurerm_private_dns_zone" "pvt_dns_zone" {
  count               = var.enable_private_dns_zone ? 1 : 0
  name                = var.pvt_dns_zone_domain
  resource_group_name = data.azurerm_resource_group.rg.name
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_private_dns_zone_virtual_network_link" "pvt_dns_zone_vnet_link" {
  count                 = var.enable_private_dns_zone ? 1 : 0
  name                  = "link-${var.container_app_env_name}"
  resource_group_name   = data.azurerm_resource_group.rg.name
  virtual_network_id    = data.azurerm_virtual_network.vnet.id
  private_dns_zone_name = azurerm_private_dns_zone.pvt_dns_zone[0].name
  lifecycle {
    ignore_changes = [tags]
  }
}

# resource "azurerm_private_dns_a_record" "a_record" {
#   depends_on          = [azurerm_private_endpoint.containerapp_env_pe]
#   name                = split(".", azurerm_container_app_environment.containerappenv[0].default_domain)[0]
#   zone_name           = azurerm_private_dns_zone.pvt_dns_zone[0].name
#   resource_group_name = data.azurerm_resource_group.rg.name
#   ttl                 = 300
#   records             = [azurerm_private_endpoint.containerapp_env_pe[0].private_service_connection[0].private_ip_address]
# }

# Create DNS Zones
resource "azurerm_private_dns_zone" "dns_zone" {
  for_each = {
    keyvault = "privatelink.vaultcore.azure.net"
    storage  = "privatelink.blob.core.windows.net"
    acr      = "privatelink.azurecr.io"
    cosmosdb = "privatelink.mongo.cosmos.azure.com"
  }

  name                = each.value
  resource_group_name = data.azurerm_resource_group.rg.name
  lifecycle {
    ignore_changes = [tags]
  }
}

# Link DNS Zones to VNet
resource "azurerm_private_dns_zone_virtual_network_link" "dns_zone_link" {
  for_each = azurerm_private_dns_zone.dns_zone
  lifecycle {
    ignore_changes = [tags]
  }
  name                  = "link-${each.key}"
  resource_group_name   = data.azurerm_resource_group.rg.name
  private_dns_zone_name = each.value.name
  virtual_network_id    = data.azurerm_virtual_network.vnet.id
  registration_enabled  = false
}
