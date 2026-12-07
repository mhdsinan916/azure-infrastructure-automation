
# 1. Create Public IP for each VM
resource "azurerm_public_ip" "public_ip" {
  for_each = var.vms

  name                = "${each.value.name}-pip"
  resource_group_name = var.resource_group_name
  location            = var.location

  allocation_method = "Static"
  sku               = "Standard"
}

# 2. Create Network Interface
resource "azurerm_network_interface" "nic" {
  for_each = var.vms

  name                = "${each.value.name}-nic"
  resource_group_name = var.resource_group_name
  location            = var.location

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.key]
    private_ip_address_allocation = "Dynamic"

    # Attach Public IP
    public_ip_address_id = azurerm_public_ip.public_ip[each.key].id
  }
}

# 3. Create Linux Virtual Machines
resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.vms

  name                = each.value.name
  size                = each.value.size
  location            = var.location
  resource_group_name = var.resource_group_name

  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}

# 4. Output Public IP addresses
output "vm_public_ips" {
  description = "Public IP addresses of all VMs"

  value = {
    for key, ip in azurerm_public_ip.public_ip :
    key => ip.ip_address
  }
}
