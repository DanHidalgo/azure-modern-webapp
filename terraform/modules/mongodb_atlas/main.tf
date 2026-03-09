variable "org_id" {}

resource "mongodbatlas_project" "project" {
  name   = "azure-project"
  org_id = var.org_id
}

resource "mongodbatlas_cluster" "cluster" {
  project_id = mongodbatlas_project.project.id
  name       = "cluster0"

  provider_name = "TENANT"
  backing_provider_name = "AWS"
  provider_region_name  = "US_EAST_1"
}

resource "mongodbatlas_database_user" "user" {
  username           = "appuser"
  password           = "StrongPassword123!"
  project_id         = mongodbatlas_project.project.id
  auth_database_name = "admin"

  roles {
    role_name     = "readWrite"
    database_name = "appdb"
  }
}

resource "mongodbatlas_project_ip_access_list" "access" {
  project_id = mongodbatlas_project.project.id
  cidr_block = "0.0.0.0/0"
}

output "connection_string" {
  value = mongodbatlas_cluster.cluster.connection_strings[0].standard_srv
}