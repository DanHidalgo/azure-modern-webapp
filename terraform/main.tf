module "resource_group" {
  source   = "./modules/resource_group"
  name     = var.resource_group_name
  location = var.location
}

module "key_vault" {
  source         = "./modules/key_vault"
  resource_group = module.resource_group.name
  location       = var.location
}

module "mongodb" {
  source = "./modules/mongodb_atlas"
  org_id = var.mongodb_org_id
}

module "app_service" {
  source         = "./modules/app_service"
  resource_group = module.resource_group.name
  location       = var.location
  mongodb_uri    = module.mongodb.connection_string
  key_vault_id   = module.key_vault.id
}

module "static_web_app" {
  source         = "./modules/static_web_app"
  resource_group = module.resource_group.name
  location       = var.location
}