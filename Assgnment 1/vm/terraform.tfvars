vms = {

  vm1 = {

    name     = "linux-vm"
    location = "Central India"

    rg_name = "dev-rg"

    size = "Standard_B1s"

    admin_username = "azureuser"
    admin_password = "Password@123"

    nic_id = "/subscriptions/xxxxxxxx/resourceGroups/dev-rg/providers/Microsoft.Network/networkInterfaces/vm-nic"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"

  }

}