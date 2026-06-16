# 1. Pichle folder mein bani hui NICs ka data fetch karne ke liye
data "azurerm_network_interface" "nic" {
  for_each            = var.archvm
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

# 2. Linux VM Resource (Looping only Linux objects)
resource "azurerm_linux_virtual_machine" "linuxvm" {
  for_each = {
    for k, v in var.archvm : k => v
    if v.os_type == "linux"
  }

  name                            = each.value.vm_name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false

  network_interface_ids = [
    data.azurerm_network_interface.nic[each.key].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

# 3. Windows VM Resource (Looping only Windows objects)
resource "azurerm_windows_virtual_machine" "windowsvm" {
  for_each = {
    for k, v in var.archvm : k => v
    if v.os_type == "windows"
  }

  name                = each.value.vm_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password

  network_interface_ids = [
    data.azurerm_network_interface.nic[each.key].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}