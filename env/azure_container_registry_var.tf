# Azure Container Registry Variables

# Feature Flag
variable "enable_container_registry" {
  description = "Flag to enable the creation of an Azure Container Registry."
  type        = bool
}

# ACR Configuration Variables
variable "acr_name" {
  description = "The name of the Azure Container Registry."
  type        = string
}

variable "acr_sku" {
  description = "The SKU for the Azure Container Registry."
  type        = string

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.acr_sku)
    error_message = "ACR SKU must be one of: Basic, Standard, Premium."
  }
}

variable "acr_admin_enabled" {
  description = "Whether to enable admin user for the Azure Container Registry."
  type        = bool
}

variable "acr_public_network_access_enabled" {
  description = "Whether public network access is enabled for the Container Registry."
  type        = bool
}
