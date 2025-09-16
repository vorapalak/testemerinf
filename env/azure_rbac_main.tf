# RBAC Role Assignments for Managed Identity
#
# This file configures Role-Based Access Control (RBAC) permissions for the user-assigned managed identity
# used by the MAS (Measurement and Analytics System) infrastructure.
#
# Permissions granted to the managed identity:
# 
# Azure Container Registry (ACR):
# - AcrPull: Pull container images from the registry (required for container apps)
# - AcrPush: Push container images to the registry (optional, for CI/CD scenarios)
#
# Container Apps Environment:
# - Container Apps Contributor: Manage container apps and environments
#
# Storage Account:
# - Storage Blob Data Contributor: Read, write, and delete blob data
# - Storage Account Key Operator Service Role: Access to storage account keys (optional)
# - Storage Queue Data Contributor: Manage queue data (optional)
# - Storage Table Data Contributor: Manage table data (optional)
#
# Key Vault:
# - Key Vault Secrets User: Read secrets from the key vault
# - Key Vault Crypto User: Use cryptographic keys (optional)
# - Key Vault Certificate User: Use certificates (optional)
#
# Cosmos DB (MongoDB):
# - Cosmos DB Account Reader Role: Read metadata and properties
# - DocumentDB Account Contributor: Full access to Cosmos DB operations (optional)
#
# Monitoring and Observability:
# - Application Insights Component Contributor: Manage Application Insights
# - Log Analytics Contributor: Manage Log Analytics workspace
# - Monitoring Metrics Publisher: Publish custom metrics (optional)
#
# Network and Infrastructure:
# - Reader: Read access to resource group for resource discovery (optional)
# - Network Contributor: Manage network resources for private endpoints (optional)
# - Private DNS Zone Contributor: Manage private DNS zones (optional)
#
# Service Connection: MSOL-MAS-FX-N-SECRET has User Access Administrator with complete access

# Azure Container Registry - Pull permission
resource "azurerm_role_assignment" "umi_acr_pull" {
  count                = var.enable_container_registry && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_container_registry.containerapps_acr[0].id
  role_definition_name = "AcrPull"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_container_registry.containerapps_acr]
}

# Azure Container Registry - Push permission (for CI/CD scenarios)
resource "azurerm_role_assignment" "umi_acr_push" {
  count                = var.enable_container_registry && var.enable_rbac_assignments && var.enable_acr_push_permissions ? 1 : 0
  scope                = azurerm_container_registry.containerapps_acr[0].id
  role_definition_name = "AcrPush"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_container_registry.containerapps_acr]
}

# Container Apps Environment - Contributor access
resource "azurerm_role_assignment" "umi_container_apps_env_contributor" {
  count                = var.enable_container_app_environment && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_container_app_environment.containerappenv[0].id
  role_definition_name = "Container Apps Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_container_app_environment.containerappenv]
}

# Container App - Contributor access
resource "azurerm_role_assignment" "umi_container_apps_contributor" {
  count                = var.enable_container_app && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_container_app.containerapp[0].id
  role_definition_name = "Container Apps Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_container_app.containerapp]
}

# Storage Account - Storage Blob Data Contributor
resource "azurerm_role_assignment" "umi_storage_blob_contributor" {
  count                = var.enable_storage_account && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_storage_account.containerapps_storage[0].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_storage_account.containerapps_storage]
}

# Storage Account - Storage Account Key Operator Service Role
resource "azurerm_role_assignment" "umi_storage_key_operator" {
  count                = var.enable_storage_account && var.enable_rbac_assignments && var.enable_storage_key_access ? 1 : 0
  scope                = azurerm_storage_account.containerapps_storage[0].id
  role_definition_name = "Storage Account Key Operator Service Role"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_storage_account.containerapps_storage]
}

# Storage Account - Storage Queue Data Contributor (if needed for messaging)
resource "azurerm_role_assignment" "umi_storage_queue_contributor" {
  count                = var.enable_storage_account && var.enable_rbac_assignments && var.enable_storage_queue_access ? 1 : 0
  scope                = azurerm_storage_account.containerapps_storage[0].id
  role_definition_name = "Storage Queue Data Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_storage_account.containerapps_storage]
}

# Storage Account - Storage Table Data Contributor (if needed for table storage)
resource "azurerm_role_assignment" "umi_storage_table_contributor" {
  count                = var.enable_storage_account && var.enable_rbac_assignments && var.enable_storage_table_access ? 1 : 0
  scope                = azurerm_storage_account.containerapps_storage[0].id
  role_definition_name = "Storage Table Data Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_storage_account.containerapps_storage]
}

# Key Vault - Key Vault Administrator (for the service principal to manage RBAC settings)
resource "azurerm_role_assignment" "spn_keyvault_administrator" {
  count                = var.enable_key_vault && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_key_vault.containerapps_keyvault[0].id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
  principal_type       = "ServicePrincipal"
}

# Key Vault - Key Vault Administrator (for the UMI)
resource "azurerm_role_assignment" "umi_keyvault_administrator" {
  count                = var.enable_key_vault && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_key_vault.containerapps_keyvault[0].id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"
}

# Key Vault - Key Vault Secrets User
resource "azurerm_role_assignment" "umi_keyvault_secrets_user" {
  count                = var.enable_key_vault && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_key_vault.containerapps_keyvault[0].id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_key_vault.containerapps_keyvault]
}

# Key Vault - Key Vault Crypto User (for encryption operations)
resource "azurerm_role_assignment" "umi_keyvault_crypto_user" {
  count                = var.enable_key_vault && var.enable_rbac_assignments && var.enable_keyvault_crypto_access ? 1 : 0
  scope                = azurerm_key_vault.containerapps_keyvault[0].id
  role_definition_name = "Key Vault Crypto User"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_key_vault.containerapps_keyvault]
}

# Key Vault - Key Vault Certificate User (if certificates are used)
resource "azurerm_role_assignment" "umi_keyvault_certificate_user" {
  count                = var.enable_key_vault && var.enable_rbac_assignments && var.enable_keyvault_certificate_access ? 1 : 0
  scope                = azurerm_key_vault.containerapps_keyvault[0].id
  role_definition_name = "Key Vault Certificate User"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_key_vault.containerapps_keyvault]
}

# Cosmos DB - Cosmos DB Account Reader Role
resource "azurerm_role_assignment" "umi_cosmosdb_account_reader" {
  count                = var.enable_cosmos_db && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_cosmosdb_account.cosmo_db[0].id
  role_definition_name = "Cosmos DB Account Reader Role"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_cosmosdb_account.cosmo_db]
}

# Cosmos DB - DocumentDB Account Contributor (for MongoDB operations)
# resource "azurerm_role_assignment" "umi_cosmosdb_contributor" {
#   count                = var.enable_cosmos_db && var.enable_rbac_assignments && var.enable_cosmosdb_write_access ? 1 : 0
#   scope                = azurerm_cosmosdb_account.cosmo_db[0].id
#   role_definition_name = "DocumentDB Account Contributor"
#   principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
#   principal_type       = "ServicePrincipal"

#   depends_on = [azurerm_cosmosdb_account.cosmo_db]
# }

# Application Insights - Application Insights Component Contributor
resource "azurerm_role_assignment" "umi_appinsights_contributor" {
  count                = var.enable_application_insights && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_application_insights.app_insights[0].id
  role_definition_name = "Application Insights Component Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_application_insights.app_insights]
}

# Log Analytics Workspace - Log Analytics Contributor
resource "azurerm_role_assignment" "umi_log_analytics_contributor" {
  count                = var.enable_log_analytics && var.enable_rbac_assignments ? 1 : 0
  scope                = azurerm_log_analytics_workspace.containerapps_log_workspace[0].id
  role_definition_name = "Log Analytics Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_log_analytics_workspace.containerapps_log_workspace]
}

# Resource Group - Reader access (for resource discovery)
resource "azurerm_role_assignment" "umi_resource_group_reader" {
  count                = var.enable_rbac_assignments && var.enable_resource_group_reader_access ? 1 : 0
  scope                = data.azurerm_resource_group.rg.id
  role_definition_name = "Reader"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"
}

# Virtual Network - Network Contributor (if private endpoints are used)
# resource "azurerm_role_assignment" "umi_network_contributor" {
#   count                = var.enable_rbac_assignments && var.enable_network_contributor_access && (var.enable_private_endpoint_aca || var.enable_private_endpoint_acr || var.enable_private_endpoint_cdb || var.enable_private_endpoint_kv || var.enable_private_endpoint_sta) ? 1 : 0
#   scope                = data.azurerm_virtual_network.vnet.id
#   role_definition_name = "Network Contributor"
#   principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
#   principal_type       = "ServicePrincipal"
# }

# Private DNS Zone - Private DNS Zone Contributor (if private DNS zones are used)
resource "azurerm_role_assignment" "umi_private_dns_contributor" {
  count                = var.enable_rbac_assignments && var.enable_private_dns_contributor_access ? 1 : 0
  scope                = data.azurerm_resource_group.rg.id
  role_definition_name = "Private DNS Zone Contributor"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"
}

# Monitoring - Monitoring Metrics Publisher (for custom metrics)
resource "azurerm_role_assignment" "umi_monitoring_metrics_publisher" {
  count                = var.enable_rbac_assignments && var.enable_monitoring_metrics_publisher ? 1 : 0
  scope                = data.azurerm_resource_group.rg.id
  role_definition_name = "Monitoring Metrics Publisher"
  principal_id         = data.azurerm_user_assigned_identity.umi.principal_id
  principal_type       = "ServicePrincipal"
}
