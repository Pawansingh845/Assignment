resource "azurerm_linux_virtual_machine" "vm" {

  for_each = var.vms

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  size = each.value.size

  admin_username = each.value.admin_username
  admin_password = each.value.admin_password

  disable_password_authentication = false

  network_interface_ids = [
    each.value.nic_id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}