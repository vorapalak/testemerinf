# Global Configuration Variables
# Location
variable "location" {
  description = "The Azure region where the resources will be deployed."
  type        = string
}

# Feature Flags - Control which resources to deploy
variable "enable_private_endpoint_aca" {
  description = "Flag to enable the creation of a private endpoint for the Container Apps environment."
  type        = bool
}

variable "enable_private_endpoint_acr" {
  description = "Flag to enable the creation of a private endpoint for the Azure Container Registry."
  type        = bool
}

variable "enable_private_endpoint_cdb" {
  description = "Flag to enable the creation of a private endpoint for the Cosmos DB."
  type        = bool
}

variable "enable_private_endpoint_kv" {
  description = "Flag to enable the creation of a private endpoint for the Key Vault."
  type        = bool
}

variable "enable_private_endpoint_sta" {
  description = "Flag to enable the creation of a private endpoint for the Storage Account."
  type        = bool
}

variable "enable_private_dns_zone" {
  description = "Flag to enable the creation of a private DNS zone."
  type        = bool
}

variable "enable_application_insights" {
  description = "Flag to enable the creation of Application Insights."
  type        = bool
}

variable "enable_container_app_environment" {
  description = "Flag to enable the creation of an Azure Container App Environment."
  type        = bool
}

variable "enable_container_app" {
  description = "Flag to enable the creation of an Azure Container App."
  type        = bool
}


variable "enable_cosmos_db" {
  description = "Flag to enable the creation of an Azure Cosmos DB."
  type        = bool
}

variable "enable_key_vault" {
  description = "Flag to enable the creation of an Azure Key Vault."
  type        = bool
}

variable "enable_log_analytics" {
  description = "Flag to enable the creation of a Log Analytics Workspace."
  type        = bool
}

variable "enable_storage_account" {
  description = "Flag to enable the creation of an Azure Storage Account."
  type        = bool
}
