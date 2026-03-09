output "resource_group" {
  value = module.resource_group.name
}

output "mongodb_connection_string" {
  value     = module.mongodb.connection_string
  sensitive = true
}