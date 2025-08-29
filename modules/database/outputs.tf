output "sql_server_fqdn" {
  value = azurerm_mssql_server.main.fully_qualified_domain_name
}

output "sql_database_name" {
  value = azurerm_mssql_database.main.name
}

output "sql_username" {
  value = azurerm_mssql_server.main.administrator_login
}

output "sql_server_name" {
  value = azurerm_mssql_server.main.name
}