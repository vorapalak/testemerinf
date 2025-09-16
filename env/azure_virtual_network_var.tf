variable "vnet_name" {
  description = "The name of the virtual network."
  type        = string
}

variable "aca_subnet_name" {
  description = "The name of the subnet within the virtual network."
  type        = string
}

variable "pe_subnet_name" {
  description = "The name of the private endpoint subnet within the virtual network."
  type        = string
}
