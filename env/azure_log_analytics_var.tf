# Log Analytics Workspace variables
variable "log_analytics_workspace_name" {
  description = "The name of the Log Analytics workspace."
  type        = string
}

variable "log_analytics_sku" {
  description = "The SKU for the Log Analytics workspace."
  type        = string
}
