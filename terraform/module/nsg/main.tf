resource "azurerm_network_security_group" "nsg" {
  for_each = var.nsg_names

  name                = each.value
  location            = var.location
  resource_group_name = var.resource_group_name

}
resource "azurerm_network_security_rule" "rules" {
  for_each = var.security_rules

  name                       = each.value.name
  priority                   = each.value.priority
  direction                  = "Inbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = each.value.destination_port
  source_address_prefix      = each.value.source_address
  destination_address_prefix = "*"

  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_key].name

}