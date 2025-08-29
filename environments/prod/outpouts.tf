output "load_balancer_ip" {
  value = module.networking.lb_public_ip_address
}

output "database_host" {
  value = module.database.sql_server_fqdn  # Updated to match SQL module output
}

output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "database_name" {
  value = module.database.sql_database_name  # Updated to match SQL module output
}

output "database_username" {
  value = module.database.sql_username  # Updated to match SQL module output
}