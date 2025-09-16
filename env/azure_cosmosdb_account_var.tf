# Cosmos DB variables
variable "cosmos_db_name" {
  description = "The name of the Cosmos DB account."
  type        = string
}

variable "cosmos_db_offer_type" {
  description = "The offer type for the Cosmos DB account."
  type        = string
}

variable "cosmos_db_kind" {
  description = "The kind of Cosmos DB account."
  type        = string
}

variable "cosmo_mongo_db_name" {
  description = "The name of the Cosmos DB Mongo database."
  type        = string
}

# Cosmos DB Geo-location settings
variable "cosmos_db_geo_locations" {
  description = "List of geo-locations for the Cosmos DB account."
  type = list(object({
    location          = string
    failover_priority = number
    zone_redundant    = optional(bool, false)
  }))
}

# Cosmos DB Consistency Policy
variable "cosmos_db_consistency_policy" {
  description = "Consistency policy for the Cosmos DB account."
  type = object({
    consistency_level       = string
    max_interval_in_seconds = optional(number)
    max_staleness_prefix    = optional(number)
  })
}

# Cosmos DB Capabilities
variable "cosmos_db_capabilities" {
  description = "List of capabilities to enable on the Cosmos DB account."
  type        = list(string)
}

# Cosmos DB Network settings
variable "cosmos_db_public_network_access_enabled" {
  description = "Whether public network access is enabled for the Cosmos DB account."
  type        = bool
}

# Cosmos DB IP Range Filter
variable "cosmos_db_ip_range_filter" {
  description = "List of IP addresses or CIDR ranges to allow access to the Cosmos DB account."
  type        = list(string)
}

# Cosmos DB Backup settings
variable "cosmos_db_backup" {
  description = "Backup configuration for the Cosmos DB account."
  type = object({
    type                = string
    interval_in_minutes = optional(number)
    retention_in_hours  = optional(number)
    storage_redundancy  = optional(string)
  })
}
