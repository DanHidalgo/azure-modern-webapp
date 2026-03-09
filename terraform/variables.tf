variable "location" {
  default = "East US"
}

variable "resource_group_name" {}

variable "mongodb_public_key" {
  sensitive = true
}

variable "mongodb_private_key" {
  sensitive = true
}

variable "mongodb_org_id" {}

variable "app_name" {
  default = "modern-web-app"
}