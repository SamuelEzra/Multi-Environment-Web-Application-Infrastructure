resource "azurerm_mssql_server" "main" {
  name                         = "sql-${var.environment}-${random_string.suffix.result}"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.db_username
  administrator_login_password = var.db_password

  public_network_access_enabled = true

  tags = {
    Environment = var.environment
  }
}

resource "azurerm_mssql_database" "main" {
  name           = var.db_name
  server_id      = azurerm_mssql_server.main.id
  collation      = "SQL_Latin1_General_CP1_CI_AS"
  license_type   = "LicenseIncluded"
  max_size_gb    = 2
  sku_name       = "Basic"  # Basic tier for development
  zone_redundant = false

  tags = {
    Environment = var.environment
  }
}

# Allow all IP addresses for development
resource "azurerm_mssql_firewall_rule" "allow_all" {
  name             = "allow-all-ips"
  server_id        = azurerm_mssql_server.main.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "255.255.255.255"
}

resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}