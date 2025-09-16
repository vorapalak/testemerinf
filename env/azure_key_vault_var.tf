# Key Vault variables
variable "kv_name" {
  description = "The name of the Key Vault."
  type        = string
}

variable "kv_sku" {
  description = "The SKU name for the Key Vault."
  type        = string
}

# Key Vault Access Policy settings
# variable "kv_access_policies" {
#   description = "List of access policies for the Key Vault."
#   type = list(object({
#     tenant_id               = string
#     object_id               = string
#     key_permissions         = optional(list(string), [])
#     secret_permissions      = optional(list(string), [])
#     certificate_permissions = optional(list(string), [])
#     storage_permissions     = optional(list(string), [])
#   }))
#   default = []
# }

# Key Vault default access policy permissions
# variable "kv_default_key_permissions" {
#   description = "Default key permissions for the current client."
#   type        = list(string)
# }

# variable "kv_default_secret_permissions" {
#   description = "Default secret permissions for the current client."
#   type        = list(string)
# }

# variable "kv_default_certificate_permissions" {
#   description = "Default certificate permissions for the current client."
#   type        = list(string)
# }

# Key Vault security settings
variable "kv_enabled_for_disk_encryption" {
  description = "Whether Azure Disk Encryption is permitted to retrieve secrets from the vault."
  type        = bool
}

variable "kv_enabled_for_deployment" {
  description = "Whether Azure Virtual Machines are permitted to retrieve certificates stored as secrets from the vault."
  type        = bool
}

variable "kv_enabled_for_template_deployment" {
  description = "Whether Azure Resource Manager is permitted to retrieve secrets from the vault."
  type        = bool
}

variable "kv_public_network_access_enabled" {
  description = "Whether public network access is enabled for the Key Vault."
  type        = bool
}

variable "kv_enable_rbac_authorization" {
  description = "Whether Azure Key Vault uses Role Based Access Control (RBAC) for authorization."
  type        = bool
}

variable "kv_purge_protection_enabled" {
  description = "Whether purge protection is enabled for this Key Vault."
  type        = bool
}

variable "kv_soft_delete_retention_days" {
  description = "The number of days that items should be retained for once soft-deleted."
  type        = number

  validation {
    condition     = var.kv_soft_delete_retention_days >= 7 && var.kv_soft_delete_retention_days <= 90
    error_message = "Soft delete retention days must be between 7 and 90."
  }
}

# Key Vault network settings
variable "kv_network_access_default_action" {
  description = "The default action to use when no rules match from ip_rules / virtual_network_subnet_ids."
  type        = string

  validation {
    condition     = contains(["Allow", "Deny"], var.kv_network_access_default_action)
    error_message = "Network access default action must be either 'Allow' or 'Deny'."
  }
}

variable "kv_network_access_bypass" {
  description = "Specifies which traffic can bypass the network rules."
  type        = string

  validation {
    condition     = contains(["AzureServices", "None"], var.kv_network_access_bypass)
    error_message = "Network access bypass must be either 'AzureServices' or 'None'."
  }
}
