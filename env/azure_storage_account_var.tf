# Storage Account variables
variable "storage_account_name" {
  description = "The name of the storage account for the Container Apps environment."
  type        = string
}

variable "storage_account_tier" {
  description = "The tier of the storage account."
  type        = string

  validation {
    condition     = contains(["Standard", "Premium"], var.storage_account_tier)
    error_message = "Storage account tier must be either 'Standard' or 'Premium'."
  }
}

variable "storage_account_replication_type" {
  description = "The replication type of the storage account."
  type        = string

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"], var.storage_account_replication_type)
    error_message = "Storage account replication type must be one of: LRS, GRS, RAGRS, ZRS, GZRS, RAGZRS."
  }
}

# Storage Account security settings
variable "storage_account_public_network_access_enabled" {
  description = "Whether public network access is enabled for the storage account."
  type        = bool
}

variable "storage_account_allow_nested_items_to_be_public" {
  description = "Allow or disallow nested items (e.g. blobs, files, containers) to be publicly accessible."
  type        = bool
}

variable "storage_account_shared_access_key_enabled" {
  description = "Indicates whether the storage account permits requests to be authorized with the account access key via Shared Key."
  type        = bool
}

variable "storage_account_min_tls_version" {
  description = "The minimum supported TLS version for the storage account."
  type        = string

  validation {
    condition     = contains(["TLS1_0", "TLS1_1", "TLS1_2"], var.storage_account_min_tls_version)
    error_message = "TLS version must be one of: TLS1_0, TLS1_1, TLS1_2."
  }
}

# Storage Account blob properties
variable "storage_account_blob_properties" {
  description = "Blob service properties for the storage account."
  type = object({
    versioning_enabled       = optional(bool, false)
    change_feed_enabled      = optional(bool, false)
    default_service_version  = optional(string, "2020-06-12")
    last_access_time_enabled = optional(bool, false)
    container_delete_retention_policy = optional(object({
      days = optional(number, 7)
    }), {})
    delete_retention_policy = optional(object({
      days = optional(number, 7)
    }), {})
  })
}

# Storage Account network rules
variable "storage_account_network_rules" {
  description = "Network rules for the storage account."
  type = object({
    default_action             = optional(string, "Deny")
    bypass                     = optional(set(string), ["AzureServices"])
    ip_rules                   = optional(set(string), [])
    virtual_network_subnet_ids = optional(set(string), [])
  })
}

# Storage Account containers
variable "storage_account_containers" {
  description = "List of storage containers to create."
  type = list(object({
    name                  = string
    container_access_type = optional(string, "private")
  }))
}

# Storage Account queues
variable "storage_account_queues" {
  description = "List of storage queues to create."
  type        = list(string)
}

# Storage Account tables
variable "storage_account_tables" {
  description = "List of storage tables to create."
  type        = list(string)
}

# Storage Account file shares
variable "storage_account_file_shares" {
  description = "List of file shares to create."
  type = list(object({
    name  = string
    quota = optional(number, 5120)
  }))
}
