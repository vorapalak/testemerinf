variable "private_endpoint_name_aca" {
  description = "The name of the private endpoint for the Container Apps environment."
  type        = string
}

variable "private_endpoint_name_kv" {
  description = "The name of the private endpoint for the Key Vault."
  type        = string
}

variable "private_endpoint_name_storage" {
  description = "The name of the private endpoint for the Storage Account."
  type        = string
}

variable "private_endpoint_name_acr" {
  description = "The name of the private endpoint for the Azure Container Registry."
  type        = string
}

variable "private_endpoint_name_cosmosdb" {
  description = "The name of the private endpoint for the Cosmos DB."
  type        = string
}
