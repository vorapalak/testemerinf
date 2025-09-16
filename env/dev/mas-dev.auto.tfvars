######### THIS HAS TO BE CREATED IN AZURE BEFORE RUNNING TERRAFORM #############

# RG
rg_name      = "rg-z-cus-msol-mas-n-001"
vnet_rg_name = "virtual-network"

# Location
location = "northcentralus"

# Vnet
vnet_name       = "vnet-z-mas-002"
pe_subnet_name  = "sn-z-autosol-mas-n-001"
aca_subnet_name = "sn-z-autosol-mas-n-002"
#######################################################################

# Feature Flags
enable_container_registry        = true
enable_private_endpoint_acr      = true
enable_container_app             = true
enable_container_app_environment = true
enable_private_endpoint_aca      = true
enable_cosmos_db                 = true
enable_private_endpoint_cdb      = true
enable_key_vault                 = true
enable_private_endpoint_kv       = true
enable_storage_account           = true
enable_private_endpoint_sta      = true
enable_private_dns_zone          = true
enable_application_insights      = true
enable_log_analytics             = true

# Log Analytics Workspace variables
log_analytics_workspace_name = "law-cus-msol-mas-n-001"
log_analytics_sku            = "PerGB2018"

# Application Insights variables
application_insights_name = "ai-cus-msol-mas-n-001"
application_insights_type = "web"

# Key Vault variables
kv_name = "kv-cus-msol-mas-n-001"
kv_sku  = "standard"
# kv_default_key_permissions         = ["Get", "List", "Create", "Delete", "Update", "Recover", "Backup", "Restore"]
# kv_default_secret_permissions      = ["Get", "List", "Set", "Delete", "Recover", "Backup", "Restore"]
# kv_default_certificate_permissions = ["Get", "List", "Create", "Delete", "Update", "ManageContacts", "ManageIssuers", "GetIssuers", "ListIssuers", "SetIssuers", "DeleteIssuers"]
kv_enabled_for_disk_encryption     = false
kv_enabled_for_deployment          = false
kv_enabled_for_template_deployment = false
kv_public_network_access_enabled   = false
kv_enable_rbac_authorization       = true
kv_purge_protection_enabled        = false
kv_soft_delete_retention_days      = 90
kv_network_access_default_action   = "Deny"
kv_network_access_bypass           = "AzureServices"
# kv_access_policies                 = []

# Azure Container Registry variables
acr_name                          = "acrcusmsolmasn001"
acr_sku                           = "Premium"
acr_admin_enabled                 = false
acr_public_network_access_enabled = false

# Storage Account variables
storage_account_name                            = "sascusmsolmasn001"
storage_account_tier                            = "Standard"
storage_account_replication_type                = "LRS"
storage_account_public_network_access_enabled   = false
storage_account_allow_nested_items_to_be_public = false
storage_account_shared_access_key_enabled       = true
storage_account_min_tls_version                 = "TLS1_2"
storage_account_blob_properties = {
  versioning_enabled       = false
  change_feed_enabled      = false
  default_service_version  = "2020-06-12"
  last_access_time_enabled = false
  container_delete_retention_policy = {
    days = 7
  }
  delete_retention_policy = {
    days = 7
  }
}
storage_account_network_rules = {
  default_action             = "Deny"
  bypass                     = ["AzureServices"]
  ip_rules                   = []
  virtual_network_subnet_ids = []
}
storage_account_containers  = []
storage_account_queues      = []
storage_account_tables      = []
storage_account_file_shares = []

# Private DNS Zone variables
pvt_dns_zone_domain = "privatelink.northcentralus.azurecontainerapps.io"

# Private Endpoint variables
private_endpoint_name_aca      = "acape-cus-msol-mas-n-001"
private_endpoint_name_kv       = "kvpe-cus-msol-mas-n-001"
private_endpoint_name_storage  = "stpe-cus-msol-mas-n-001"
private_endpoint_name_acr      = "acrpe-cus-msol-mas-n-001"
private_endpoint_name_cosmosdb = "csmsdbpe-cus-msol-mas-n-001"
# Cosmos DB variables
cosmos_db_name                          = "cosmodb-cus-msol-mas-n-001"
cosmos_db_offer_type                    = "Standard"
cosmos_db_kind                          = "MongoDB"
cosmos_db_capabilities                  = ["EnableMongo"]
cosmos_db_public_network_access_enabled = false
cosmos_db_consistency_policy = {
  consistency_level       = "Session"
  max_interval_in_seconds = 5
  max_staleness_prefix    = 100
}
cosmos_db_backup = {
  type                = "Periodic"
  interval_in_minutes = 240
  retention_in_hours  = 8
  storage_redundancy  = "Geo"
}
cosmo_mongo_db_name       = "mongo-cus-msol-mas-n-001"
cosmos_db_ip_range_filter = ["13.88.56.148", "13.91.105.215", "13.95.130.121", "20.245.81.54", "4.210.172.107", "40.118.23.126", "40.80.152.199", "40.91.218.243"]
cosmos_db_geo_locations   = []

# Container Apps Environment variables
container_app_env_name         = "aca-env-cus-msol-mas-n-001"
logs_destination               = "log-analytics"
workload_profile_name          = "Consumption"
workload_profile_type          = "Consumption"
minimum_count_workload_profile = 1
maximum_count_workload_profile = 1
enable_internal_load_balancer  = true
aca_rg_name                    = "acalb-rg-z-cus-msol-mas-n-001"

# Container Apps variables
container_app_name          = "mas-workstation"
container_app_revision_mode = "Single"

# Container configuration variables - These will be provided by pipeline variables
# container_name   = "emr-mas-fx-api"
# container_image  = "acrcusmsolmasn001.azurecr.io/emr-mas-fx-api:1.0.61"
# container_cpu    = 0.25
# container_memory = "0.5Gi"
container_env_vars = {
  AZURE_CLIENT_ID = "06cd4676-e9d8-42da-9397-b74ae8ef0cc4"
}
# min_replicas             = 1
# max_replicas             = 2
# ingress_external_enabled = true
# ingress_target_port      = 80
# ingress_transport        = "auto"

# User Managed Identity variables
umi_name                = "umi-cus-msol-mas-n-001"
enable_rbac_assignments = true

# RBAC Configuration - Enable specific permissions as needed
enable_acr_push_permissions           = true  # Set to true for CI/CD scenarios
enable_storage_key_access             = false # Prefer managed identity authentication
enable_storage_queue_access           = false # Enable if using storage queues
enable_storage_table_access           = false # Enable if using storage tables
enable_keyvault_crypto_access         = false # Enable if using cryptographic operations
enable_keyvault_certificate_access    = false # Enable if using certificates
enable_cosmosdb_write_access          = true  # Enable for application write access to Cosmos DB
enable_resource_group_reader_access   = true  # Enable for resource discovery
enable_network_contributor_access     = true  # Enable for private endpoints
enable_private_dns_contributor_access = true  # Enable for private DNS management
enable_monitoring_metrics_publisher   = true  # Enable for custom metrics
