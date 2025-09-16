# Container Apps Environment variables
variable "container_app_env_name" {
  description = "The name of the Azure Container Apps environment."
  type        = string
}
variable "logs_destination" {
  description = "The logs destination for the Azure Container Apps environment."
  type        = string
}

variable "workload_profile_name" {
  description = "The name of the workload profile for the Azure Container Apps environment."
  type        = string
}
variable "workload_profile_type" {
  description = "The type of the workload profile for the Azure Container Apps environment."
  type        = string
}
variable "minimum_count_workload_profile" {
  description = "The minimum count for the workload profile for the Azure Container Apps environment."
  type        = number
}
variable "maximum_count_workload_profile" {
  description = "The maximum count for the workload profile for the Azure Container Apps environment."
  type        = number
}

variable "enable_internal_load_balancer" {
  description = "Enable internal load balancer for the Azure Container Apps environment."
  type        = bool
}

variable "aca_rg_name" {
  description = "The name of the resource group for the Azure Container Apps environment."
  type        = string
}

# Container Apps variables
variable "container_app_name" {
  description = "The name of the Azure Container App."
  type        = string
}
variable "container_app_revision_mode" {
  description = "The image for the Azure Container App."
  type        = string
}

# Container configuration variables
variable "container_name" {
  description = "The name of the container within the Azure Container App."
  type        = string
}

variable "container_image" {
  description = "The container image for the Azure Container App."
  type        = string
}

variable "container_cpu" {
  description = "The CPU allocation for the container."
  type        = number
}

variable "container_memory" {
  description = "The memory allocation for the container."
  type        = string
}

variable "container_env_vars" {
  description = "Environment variables for the container."
  type        = map(string)
}

variable "min_replicas" {
  description = "Minimum number of replicas for the container app."
  type        = number
}

variable "max_replicas" {
  description = "Maximum number of replicas for the container app."
  type        = number
}

variable "ingress_external_enabled" {
  description = "Enable external ingress for the container app."
  type        = bool
}

variable "ingress_target_port" {
  description = "Target port for ingress traffic."
  type        = number
}

variable "ingress_transport" {
  description = "Transport protocol for ingress."
  type        = string
}
