
resource "azurerm_network_security_group" "nsg" {
  name                = "nsg2"
  location            = "eastus"
  resource_group_name = "rg2"

  security_rule {
    name                       = "liluxvm"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

}

resource "azurerm_subnet_network_security_group_association" "nsga" {
  subnet_id                 = "/subscriptions/61fd4d7d-742d-4d50-b08e-7809b23001a1/resourceGroups/rg2/providers/Microsoft.Network/virtualNetworks/vnet2/subnets/subnet3"
  network_security_group_id = azurerm_network_security_group.nsg.id
}

resource "azurerm_network_interface" "nic" {
  name                = "linux-nic"
  location            = "eastus"
  resource_group_name = "rg2"

  ip_configuration {
    name                          = "internal"
    subnet_id                     = "/subscriptions/61fd4d7d-742d-4d50-b08e-7809b23001a1/resourceGroups/rg2/providers/Microsoft.Network/virtualNetworks/vnet2/subnets/subnet3"
    private_ip_address_allocation = "Dynamic"
  }
}



resource "azurerm_linux_virtual_machine" "linuxvm" {
  name                = "linux-machine"
  resource_group_name = "rg2"
  location            = "eastus"
  size                = "Standard_D2ds_v7"
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.nic.id,
  ]

  admin_ssh_key {
    username   = "adminuser"
    public_key = file("C:/Users/asu/.ssh/id_rsa.pub")
  }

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
