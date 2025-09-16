# Container Apps Environment
resource "azurerm_container_app_environment" "containerappenv" {
  count                      = var.enable_container_app_environment ? 1 : 0
  name                       = var.container_app_env_name
  location                   = data.azurerm_resource_group.rg.location
  resource_group_name        = data.azurerm_resource_group.rg.name
  logs_destination           = var.logs_destination
  log_analytics_workspace_id = azurerm_log_analytics_workspace.containerapps_log_workspace[0].id

  internal_load_balancer_enabled     = var.enable_internal_load_balancer
  infrastructure_resource_group_name = var.aca_rg_name
  infrastructure_subnet_id           = data.azurerm_subnet.subnet_aca.id
  workload_profile {
    name                  = var.workload_profile_name
    workload_profile_type = var.workload_profile_type
    minimum_count         = var.minimum_count_workload_profile
    maximum_count         = var.maximum_count_workload_profile
  }
  lifecycle {
    ignore_changes = [
      logs_destination,
      tags,
      log_analytics_workspace_id,
      internal_load_balancer_enabled,
      infrastructure_subnet_id,
      workload_profile,
      infrastructure_resource_group_name
    ]
  }
}

resource "azapi_update_resource" "container_app_env_public_network_access" {
  depends_on = [azurerm_container_app_environment.containerappenv]
  type       = "Microsoft.App/managedEnvironments@2024-10-02-preview"
  name       = azurerm_container_app_environment.containerappenv[0].name
  parent_id  = data.azurerm_resource_group.rg.id

  body = jsonencode({
    properties = {
      publicNetworkAccess = "Disabled"
      appLogsConfiguration = {
        destination = "log-analytics"
        logAnalyticsConfiguration = {
          customerId = azurerm_log_analytics_workspace.containerapps_log_workspace[0].workspace_id
          sharedKey  = azurerm_log_analytics_workspace.containerapps_log_workspace[0].primary_shared_key
        }
      }
    }
  })
}

resource "azapi_resource_action" "containerapp_env_identity" {
  depends_on  = [azapi_update_resource.container_app_env_public_network_access, azurerm_container_app.containerapp]
  type        = "Microsoft.App/managedEnvironments@2025-02-02-preview"
  resource_id = azurerm_container_app_environment.containerappenv[0].id
  method      = "PATCH"

  body = jsonencode({
    identity = {
      type = "UserAssigned"
      userAssignedIdentities = {
        (data.azurerm_user_assigned_identity.umi.id) = {}
      }
    }
  })

  response_export_values = ["*"]
}


# Container App
resource "azurerm_container_app" "containerapp" {
  count                        = var.enable_container_app ? 1 : 0
  depends_on                   = [azurerm_private_endpoint.containerapp_env_pe]
  name                         = var.container_app_name
  container_app_environment_id = azurerm_container_app_environment.containerappenv[0].id
  resource_group_name          = data.azurerm_resource_group.rg.name
  revision_mode                = var.container_app_revision_mode
  registry {
    server   = azurerm_container_registry.containerapps_acr[0].login_server
    identity = data.azurerm_user_assigned_identity.umi.id
  }
  identity {
    type = "UserAssigned"
    identity_ids = [
      data.azurerm_user_assigned_identity.umi.id
    ]
  }
  workload_profile_name = var.workload_profile_name
  template {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas
    container {
      name   = var.container_name
      image  = var.container_image
      cpu    = var.container_cpu
      memory = var.container_memory

      dynamic "env" {
        for_each = var.container_env_vars
        content {
          name  = env.key
          value = env.value
        }
      }
    }
  }

  ingress {
    external_enabled = var.ingress_external_enabled
    target_port      = var.ingress_target_port
    transport        = var.ingress_transport
    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
  lifecycle {
    ignore_changes = [
      template[0].container[0].image,
      template[0].container[0].cpu,
      template[0].container[0].memory,
      template[0].container[0].name,
      template[0].container[0].env,
      template[0],
      tags,
      revision_mode,
      ingress,
      secret,
      max_inactive_revisions
    ]
  }
}
