resource "azurerm_subnet" "subnet" {
  for_each = var.subnets

  name                 = each.key
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.vnet_name
  address_prefixes     = [each.value]

  dynamic "delegation" {
    for_each = lookup(var.subnet_delegation, each.key, false) ? [1] : []
    content {
      name = "mysql-delegation"

      service_delegation {
        name = "Microsoft.DBforMySQL/flexibleServers"

        actions = [
          "Microsoft.Network/virtualNetworks/subnets/join/action"
        ]
      }
    }
  }
}
