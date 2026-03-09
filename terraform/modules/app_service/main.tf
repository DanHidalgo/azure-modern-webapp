variable "resource_group" {}
variable "location" {}
variable "mongodb_uri" {}
variable "key_vault_id" {}

resource "azurerm_service_plan" "plan" {
  name                = "node-plan"
  resource_group_name = var.resource_group
  location            = var.location
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_application_insights" "insights" {
  name                = "node-insights"
  location            = var.location
  resource_group_name = var.resource_group
  application_type    = "web"
}

resource "azurerm_linux_web_app" "app" {
  name                = "node-api-app"
  resource_group_name = var.resource_group
  location            = var.location
  service_plan_id     = azurerm_service_plan.plan.id

  identity {
    type = "SystemAssigned"
  }

  site_config {
    application_stack {
      node_version = "20-lts"
    }
  }

  app_settings = {
    MONGODB_URI = var.mongodb_uri
    APPINSIGHTS_INSTRUMENTATIONKEY = azurerm_application_insights.insights.instrumentation_key
  }
}