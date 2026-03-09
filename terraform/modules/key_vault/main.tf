variable "resource_group" {}
variable "location" {}

data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  name                       = "modern-kv-demo"
  location                   = var.location
  resource_group_name        = var.resource_group
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  purge_protection_enabled   = false
  soft_delete_retention_days = 7
}

output "id" {
  value = azurerm_key_vault.kv.id
}