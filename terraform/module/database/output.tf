output "private_dns_zone_id" {
  value = azurerm_private_dns_zone.mysql.id

}
output "private_dns_zone_name" {
  value = azurerm_private_dns_zone.mysql.name


}

output "vnet_link_id" {
  value = azurerm_private_dns_zone_virtual_network_link.mysql_link.id

}
output "mysql_server_fqdn" {
  value = azurerm_mysql_flexible_server.mysql.fqdn

}
output "database_name" {
  value = azurerm_mysql_flexible_database.appdb.name

}