#Backend
terraform {
  backend "azurerm" {
    resource_group_name  = var.tfrg
    storage_account_name = var.tfsa
    container_name       = var.tfcn
    key                  = var.tfkey
  }
}

# For quick dev testing locally, enable this
# terraform {
#   backend "azurerm" {
#     resource_group_name  = "rg-z-cus-msol-mas-n-001"
#     storage_account_name = "saszcusmsolmasnmgmt"
#     container_name       = "tfstatefile"
#     key                  = "msol-mas-n-dev.tfstate"
#   }
# }
