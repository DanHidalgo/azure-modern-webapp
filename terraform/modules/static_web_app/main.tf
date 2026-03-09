variable "resource_group" {}
variable "location" {}

resource "azurerm_static_site" "swa" {
  name                = "modern-static-webapp"
  resource_group_name = var.resource_group
  location            = var.location
  sku_tier            = "Free"
  sku_size            = "Free"
}