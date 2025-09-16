# Centralized Outputs for MAS Infrastructure

# Resource Group Outputs
output "resource_group_id" {
  description = "ID of the resource group"
  value       = data.azurerm_resource_group.rg.id
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = data.azurerm_resource_group.rg.name
}

output "resource_group_location" {
  description = "Location of the resource group"
  value       = data.azurerm_resource_group.rg.location
}

# Virtual Network Outputs
output "virtual_network_id" {
  description = "ID of the virtual network"
  value       = data.azurerm_virtual_network.vnet.id
}

output "virtual_network_name" {
  description = "Name of the virtual network"
  value       = data.azurerm_virtual_network.vnet.name
}

# Container Apps Environment Outputs
output "container_app_environment_id" {
  description = "ID of the Container Apps environment"
  value       = var.enable_container_app_environment ? azurerm_container_app_environment.containerappenv[0].id : null
}

output "container_app_environment_name" {
  description = "Name of the Container Apps environment"
  value       = var.enable_container_app_environment ? azurerm_container_app_environment.containerappenv[0].name : null
}

output "container_app_environment_default_domain" {
  description = "Default domain of the Container Apps environment"
  value       = var.enable_container_app_environment ? azurerm_container_app_environment.containerappenv[0].default_domain : null
}

# Azure Container Registry Outputs
output "container_registry_id" {
  description = "ID of the Azure Container Registry"
  value       = var.enable_container_registry ? azurerm_container_registry.containerapps_acr[0].id : null
}

output "container_registry_name" {
  description = "Name of the Azure Container Registry"
  value       = var.enable_container_registry ? azurerm_container_registry.containerapps_acr[0].name : null
}

output "container_registry_login_server" {
  description = "Login server URL for the Azure Container Registry"
  value       = var.enable_container_registry ? azurerm_container_registry.containerapps_acr[0].login_server : null
}

output "container_registry_admin_username" {
  description = "Admin username for the Azure Container Registry"
  value       = var.enable_container_registry && var.acr_admin_enabled ? azurerm_container_registry.containerapps_acr[0].admin_username : null
}

# Storage Account Outputs
output "storage_account_id" {
  description = "ID of the storage account"
  value       = var.enable_storage_account ? azurerm_storage_account.containerapps_storage[0].id : null
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = var.enable_storage_account ? azurerm_storage_account.containerapps_storage[0].name : null
}

output "storage_account_primary_endpoint" {
  description = "Primary blob endpoint for the storage account"
  value       = var.enable_storage_account ? azurerm_storage_account.containerapps_storage[0].primary_blob_endpoint : null
}

output "storage_account_primary_access_key" {
  description = "Primary access key for the storage account"
  value       = var.enable_storage_account ? azurerm_storage_account.containerapps_storage[0].primary_access_key : null
  sensitive   = true
}

# Key Vault Outputs
output "key_vault_id" {
  description = "ID of the Key Vault"
  value       = var.enable_key_vault ? azurerm_key_vault.containerapps_keyvault[0].id : null
}

output "key_vault_name" {
  description = "Name of the Key Vault"
  value       = var.enable_key_vault ? azurerm_key_vault.containerapps_keyvault[0].name : null
}

output "key_vault_uri" {
  description = "URI of the Key Vault"
  value       = var.enable_key_vault ? azurerm_key_vault.containerapps_keyvault[0].vault_uri : null
}

# Cosmos DB Outputs
output "cosmos_db_id" {
  description = "ID of the Cosmos DB account"
  value       = var.enable_cosmos_db ? azurerm_cosmosdb_account.cosmo_db[0].id : null
}

output "cosmos_db_name" {
  description = "Name of the Cosmos DB account"
  value       = var.enable_cosmos_db ? azurerm_cosmosdb_account.cosmo_db[0].name : null
}

output "cosmos_db_endpoint" {
  description = "Endpoint for the Cosmos DB account"
  value       = var.enable_cosmos_db ? azurerm_cosmosdb_account.cosmo_db[0].endpoint : null
}

output "cosmos_db_primary_key" {
  description = "Primary key for the Cosmos DB account"
  value       = var.enable_cosmos_db ? azurerm_cosmosdb_account.cosmo_db[0].primary_key : null
  sensitive   = true
}

output "cosmos_db_primary_connection_string" {
  description = "Primary connection string for the Cosmos DB account"
  value       = var.enable_cosmos_db ? "AccountEndpoint=${azurerm_cosmosdb_account.cosmo_db[0].endpoint};AccountKey=${azurerm_cosmosdb_account.cosmo_db[0].primary_key};" : null
  sensitive   = true
}

output "cosmos_mongo_database_name" {
  description = "Name of the Cosmos MongoDB database"
  value       = var.enable_cosmos_db ? azurerm_cosmosdb_mongo_database.cosmo_mongo_db[0].name : null
}

# Log Analytics Workspace Outputs
output "log_analytics_workspace_id" {
  description = "ID of the Log Analytics workspace"
  value       = var.enable_log_analytics ? azurerm_log_analytics_workspace.containerapps_log_workspace[0].id : null
}

output "log_analytics_workspace_name" {
  description = "Name of the Log Analytics workspace"
  value       = var.enable_log_analytics ? azurerm_log_analytics_workspace.containerapps_log_workspace[0].name : null
}

output "log_analytics_workspace_workspace_id" {
  description = "Workspace ID of the Log Analytics workspace"
  value       = var.enable_log_analytics ? azurerm_log_analytics_workspace.containerapps_log_workspace[0].workspace_id : null
}

output "log_analytics_workspace_primary_shared_key" {
  description = "Primary shared key for the Log Analytics workspace"
  value       = var.enable_log_analytics ? azurerm_log_analytics_workspace.containerapps_log_workspace[0].primary_shared_key : null
  sensitive   = true
}

# Application Insights Outputs
output "application_insights_id" {
  description = "ID of the Application Insights component"
  value       = var.enable_application_insights ? azurerm_application_insights.app_insights[0].id : null
}

output "application_insights_name" {
  description = "Name of the Application Insights component"
  value       = var.enable_application_insights ? azurerm_application_insights.app_insights[0].name : null
}

output "application_insights_instrumentation_key" {
  description = "Instrumentation key for Application Insights"
  value       = var.enable_application_insights ? azurerm_application_insights.app_insights[0].instrumentation_key : null
  sensitive   = true
}

output "application_insights_connection_string" {
  description = "Connection string for Application Insights"
  value       = var.enable_application_insights ? azurerm_application_insights.app_insights[0].connection_string : null
  sensitive   = true
}

# Managed Identity Outputs
output "managed_identity_id" {
  description = "ID of the user-assigned managed identity"
  value       = data.azurerm_user_assigned_identity.umi.id
}

output "managed_identity_name" {
  description = "Name of the user-assigned managed identity"
  value       = data.azurerm_user_assigned_identity.umi.name
}

output "managed_identity_principal_id" {
  description = "Principal ID of the user-assigned managed identity"
  value       = data.azurerm_user_assigned_identity.umi.principal_id
}

output "managed_identity_client_id" {
  description = "Client ID of the user-assigned managed identity"
  value       = data.azurerm_user_assigned_identity.umi.client_id
}

# RBAC Summary Output
output "rbac_assignments_summary" {
  description = "Summary of RBAC assignments created for the managed identity"
  value = {
    acr_pull_enabled                   = var.enable_container_registry && var.enable_rbac_assignments
    acr_push_enabled                   = var.enable_container_registry && var.enable_rbac_assignments && var.enable_acr_push_permissions
    container_apps_contributor_enabled = var.enable_container_app_environment && var.enable_rbac_assignments
    storage_blob_contributor_enabled   = var.enable_storage_account && var.enable_rbac_assignments
    storage_key_operator_enabled       = var.enable_storage_account && var.enable_rbac_assignments && var.enable_storage_key_access
    keyvault_secrets_user_enabled      = var.enable_key_vault && var.enable_rbac_assignments
    keyvault_crypto_user_enabled       = var.enable_key_vault && var.enable_rbac_assignments && var.enable_keyvault_crypto_access
    cosmosdb_reader_enabled            = var.enable_cosmos_db && var.enable_rbac_assignments
    cosmosdb_contributor_enabled       = var.enable_cosmos_db && var.enable_rbac_assignments && var.enable_cosmosdb_write_access
    app_insights_contributor_enabled   = var.enable_application_insights && var.enable_rbac_assignments
    log_analytics_contributor_enabled  = var.enable_log_analytics && var.enable_rbac_assignments
    resource_group_reader_enabled      = var.enable_rbac_assignments && var.enable_resource_group_reader_access
    network_contributor_enabled        = var.enable_rbac_assignments && var.enable_network_contributor_access
  }
}
