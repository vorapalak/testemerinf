# MAS Infrastructure - Terraform Configuration

This repository contains the Terraform configuration for the MAS (Measurement and Analytics System) infrastructure on Azure. The infrastructure is designed to be modular, secure, and scalable.

## 🏗️ Architecture Overview

The infrastructure consists of the following Azure resources:

- **Azure Container Registry (ACR)** - Container image registry
- **Azure Container Apps Environment** - Hosting containerized applications
- **Azure Cosmos DB (MongoDB)** - NoSQL database
- **Azure Key Vault** - Secrets and certificate management
- **Azure Storage Account** - Object storage and data lake
- **Log Analytics Workspace** - Centralized logging
- **Application Insights** - Application performance monitoring
- **User-Assigned Managed Identity** - Secure authentication
- **Private Endpoints** - Network security
- **RBAC Assignments** - Fine-grained access control

## 📁 File Structure

```
terraform/env/
├── main.tf                              # Main configuration
├── provider.tf                          # Provider configuration
├── backend.tf                          # Terraform backend configuration
├── var.tf                              # Global variables
├── locals.tf                           # Local values and calculations
├── outputs.tf                          # Centralized outputs
├── azure_application_insights_*         # Application Insights configuration
├── azure_container_app_*               # Container Apps configuration
├── azure_container_registry_*          # ACR configuration
├── azure_cosmosdb_account_*            # Cosmos DB configuration
├── azure_key_vault_*                   # Key Vault configuration
├── azure_log_analytics_*               # Log Analytics configuration
├── azure_managed_identity_*            # Managed Identity configuration
├── azure_private_dns_zone_*            # Private DNS configuration
├── azure_private_endpoint_*            # Private Endpoints configuration
├── azure_rbac_*                        # RBAC assignments
├── azure_resource_group_*              # Resource Group configuration
├── azure_storage_account_*             # Storage Account configuration
├── azure_virtual_network_*             # Virtual Network configuration
└── dev/
    └── mas-dev.auto.tfvars             # Development environment variables
```

## 🚀 Quick Start

### Prerequisites

1. **Azure CLI** - Install and configure Azure CLI
2. **Terraform** - Install Terraform >= 1.0
3. **Azure Subscription** - With appropriate permissions
4. **Service Principal** - `MSOL-MAS-FX-N-SECRET` with User Access Administrator role

### Deployment Steps

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd mas-infrastructure/terraform/env
   ```

2. **Configure environment variables**

   ```bash
   # Set Azure subscription
   az account set --subscription "<subscription-id>"
   
   # Login to Azure
   az login
   ```

3. **Update tfvars file**
   Edit `dev/mas-dev.auto.tfvars` with your specific values:

   ```hcl
   # Update resource names and configuration
   rg_name = "your-resource-group"
   location = "your-region"
   # ... other variables
   ```

4. **Initialize Terraform**

   ```bash
   terraform init
   ```

5. **Plan deployment**

   ```bash
   terraform plan
   ```

6. **Apply configuration**

   ```bash
   terraform apply
   ```

## ⚙️ Configuration

### Feature Flags

Control which resources to deploy using feature flags:

```hcl
# Core Infrastructure
enable_container_registry        = true
enable_container_app_environment = true
enable_cosmos_db                 = true
enable_key_vault                = true
enable_storage_account          = true
enable_log_analytics            = true
enable_application_insights     = true

# Private Endpoints
enable_private_endpoint_acr     = true
enable_private_endpoint_aca     = true
enable_private_endpoint_cdb     = true
enable_private_endpoint_kv      = true
enable_private_endpoint_sta     = true
enable_private_dns_zone         = true

# RBAC Configuration
enable_rbac_assignments                = true
enable_cosmosdb_write_access          = true
enable_resource_group_reader_access   = true
enable_network_contributor_access     = true
enable_monitoring_metrics_publisher   = true
```

### Security Configuration

#### Key Vault Security

- **RBAC Authorization**: Can be enabled when ready (currently using access policies)
- **Soft Delete**: 7 days retention for development
- **Purge Protection**: Disabled for development flexibility
- **Network Access**: Restricted to private endpoints

#### Storage Account Security

- **Public Access**: Disabled by default
- **TLS Version**: Minimum TLS 1.2
- **Shared Access Keys**: Enabled for development (can be disabled for production)
- **Network Rules**: Deny by default, allow Azure services

#### Container Registry Security

- **Admin Account**: Disabled by default
- **Public Access**: Enabled for development environment
- **Quarantine Policy**: Disabled for development
- **Trust Policy**: Disabled for development
- **Content Trust**: Available for Premium SKU

#### Cosmos DB Security

- **Public Access**: Disabled
- **MongoDB API**: Enabled
- **Backup Policy**: Daily backups with 24-hour retention
- **Consistency Level**: Configurable per deployment

## 🔐 RBAC Permissions

The managed identity is granted the following permissions:

### Azure Container Registry

- **AcrPull**: Pull container images (always enabled)
- **AcrPush**: Push container images (dev environment only)

### Storage Account

- **Storage Blob Data Contributor**: Read/write blob data
- **Storage Queue Data Contributor**: Manage queue data (optional)
- **Storage Table Data Contributor**: Manage table data (optional)

### Key Vault

- **Key Vault Secrets User**: Read secrets
- **Key Vault Crypto User**: Cryptographic operations (optional)
- **Key Vault Certificate User**: Certificate access (optional)

### Cosmos DB

- **Cosmos DB Account Reader Role**: Read metadata
- **DocumentDB Account Contributor**: Full database access (configurable)

### Monitoring

- **Application Insights Component Contributor**: Manage Application Insights
- **Log Analytics Contributor**: Manage Log Analytics workspace
- **Monitoring Metrics Publisher**: Publish custom metrics

### Network

- **Network Contributor**: Manage network resources (when private endpoints enabled)
- **Private DNS Zone Contributor**: Manage private DNS zones
- **Reader**: Resource group access for discovery

## 🔧 Customization

### Adding New Resources

1. Create new variable files: `azure_<service>_var.tf`
2. Create main configuration: `azure_<service>_main.tf`
3. Add feature flag to `var.tf`
4. Update `locals.tf` with service configuration
5. Add outputs to `outputs.tf`
6. Update tfvars files with new variables

### Custom RBAC Assignments

Use the `custom_role_assignments` variable for additional permissions:

```hcl
custom_role_assignments = {
  "custom-role-1" = {
    scope                = "/subscriptions/xxx/resourceGroups/xxx"
    role_definition_name = "Contributor"
  }
}
```

### Environment-Specific Overrides

When you're ready to add staging/production environments, you can modify `locals.tf` to add environment-specific configurations:

```hcl
# Future: Add environment-based configurations
locals {
  environment_config = {
    dev = {
      # Development-specific settings
    }
    prod = {
      # Production-specific settings
    }
  }
}
```

## 📊 Monitoring and Outputs

### Key Outputs

The configuration provides comprehensive outputs for integration:

- Resource IDs and names
- Connection strings (marked as sensitive)
- Managed identity details
- RBAC assignment summary
- Network configuration details

### Monitoring Setup

- **Application Insights**: Automatic instrumentation for container apps
- **Log Analytics**: Centralized logging for all services
- **Custom Metrics**: Publisher role for application metrics
- **Alerts**: Configure based on Log Analytics queries

## 🔒 Security Best Practices

1. **Principle of Least Privilege**: RBAC assignments follow minimal permissions
2. **Network Isolation**: Private endpoints for all supported services
3. **Encryption**: All data encrypted at rest and in transit
4. **Key Management**: Azure Key Vault for all secrets and certificates
5. **Audit Logging**: All operations logged to Log Analytics
6. **Access Reviews**: Regular review of RBAC assignments

## 🛠️ Troubleshooting

### Common Issues

1. **Permission Errors**
   - Verify service principal has User Access Administrator role
   - Check RBAC assignments in Azure portal

2. **Network Connectivity**
   - Verify private endpoints are properly configured
   - Check NSG rules and route tables

3. **Resource Naming**
   - Ensure resource names meet Azure naming conventions
   - Check for conflicts with existing resources

### Validation Commands

```bash
# Validate configuration
terraform validate

# Check plan
terraform plan

# Verify state
terraform show

# Check outputs
terraform output
```

## 📝 Contributing

1. Follow Terraform best practices
2. Update documentation for new features
3. Test configurations in development environment
4. Use consistent naming conventions
5. Add appropriate variable validation

## 📚 References

- [Azure Terraform Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Container Apps Documentation](https://docs.microsoft.com/en-us/azure/container-apps/)
- [Azure RBAC Documentation](https://docs.microsoft.com/en-us/azure/role-based-access-control/)
- [Terraform Best Practices](https://www.terraform.io/docs/cloud/guides/recommended-practices/index.html)
