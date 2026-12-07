
resource "azurerm_private_dns_zone" "mysql" {
  name                = "mysql-private.mysql.database.azure.com"
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "mysql_link" {
  name                  = "${var.mysql_server_name}-vnet-link"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.mysql.name
  virtual_network_id    = var.vnet_id

  registration_enabled = false
}

resource "azurerm_mysql_flexible_server" "mysql" {
  name                = var.mysql_server_name
  resource_group_name = var.resource_group_name
  location            = var.location

  administrator_login    = var.mysql_admin_username
  administrator_password = var.mysql_admin_password

  version  = var.mysql_version
  sku_name = var.mysql_sku_name

  delegated_subnet_id = var.database_subnet_id
  private_dns_zone_id = azurerm_private_dns_zone.mysql.id

  backup_retention_days = 7

  storage {
    size_gb = 20
  }

  depends_on = [
    azurerm_private_dns_zone_virtual_network_link.mysql_link
  ]
}

resource "azurerm_mysql_flexible_database" "appdb" {
  name                = var.database_name
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.mysql.name

  charset   = "utf8mb4"
  collation = "utf8mb4_unicode_ci"
}
