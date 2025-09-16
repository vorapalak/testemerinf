# RBAC Configuration Variables
#
# This file contains all the variables needed to configure RBAC permissions for the managed identity.
# 
# Usage examples:
# 
# For a typical production deployment with ACR pull, storage access, and Key Vault secrets:
# enable_rbac_assignments = true
# enable_resource_group_reader_access = true
# enable_storage_key_access = false (use managed identity authentication instead)
# enable_cosmosdb_write_access = true (if application needs write access to Cosmos DB)
#
# For CI/CD scenarios where container images need to be pushed:
# enable_acr_push_permissions = true
#
# For scenarios using private endpoints:
# enable_network_contributor_access = true
# enable_private_dns_contributor_access = true

# General RBAC Control
variable "enable_rbac_assignments" {
  description = "Flag to enable RBAC role assignments for the managed identity."
  type        = bool
}

# Azure Container Registry Permissions
variable "enable_acr_push_permissions" {
  description = "Flag to enable ACR Push permissions for the managed identity (typically for CI/CD scenarios)."
  type        = bool
}

# Storage Account Permissions
variable "enable_storage_key_access" {
  description = "Flag to enable Storage Account Key Operator access for the managed identity."
  type        = bool
}

variable "enable_storage_queue_access" {
  description = "Flag to enable Storage Queue Data Contributor access for the managed identity."
  type        = bool
}

variable "enable_storage_table_access" {
  description = "Flag to enable Storage Table Data Contributor access for the managed identity."
  type        = bool
}

# Key Vault Permissions
variable "enable_keyvault_crypto_access" {
  description = "Flag to enable Key Vault Crypto User access for the managed identity."
  type        = bool
}

variable "enable_keyvault_certificate_access" {
  description = "Flag to enable Key Vault Certificate User access for the managed identity."
  type        = bool
}

# Cosmos DB Permissions
variable "enable_cosmosdb_write_access" {
  description = "Flag to enable DocumentDB Account Contributor access for the managed identity (provides write access)."
  type        = bool
}

# Resource Group Permissions
variable "enable_resource_group_reader_access" {
  description = "Flag to enable Reader access on the resource group for the managed identity."
  type        = bool
}

# Network Permissions
variable "enable_network_contributor_access" {
  description = "Flag to enable Network Contributor access for the managed identity (required for private endpoints)."
  type        = bool
}

variable "enable_private_dns_contributor_access" {
  description = "Flag to enable Private DNS Zone Contributor access for the managed identity."
  type        = bool
}

# Monitoring Permissions
variable "enable_monitoring_metrics_publisher" {
  description = "Flag to enable Monitoring Metrics Publisher access for the managed identity."
  type        = bool
}

