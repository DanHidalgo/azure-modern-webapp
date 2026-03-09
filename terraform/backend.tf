terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "tfstateclouddemo"
    container_name       = "tfstate"
    key                  = "infra.tfstate"
  }
}