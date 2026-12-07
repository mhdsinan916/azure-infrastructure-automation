resource "azurerm_subnet_network_security_group_association" "association" {
  for_each = var.association

  subnet_id                 = each.value.subnet_id
  network_security_group_id = each.value.nsg_id
}