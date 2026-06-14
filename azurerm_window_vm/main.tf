
resource "azurerm_network_security_group" "nsg" {
  name                = "nsg1"
  location            = "westus"
  resource_group_name = "rg1"

  security_rule {
    name                       = "windowport"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

}

  resource "azurerm_subnet_network_security_group_association" "nsga" {
    subnet_id                 = "/subscriptions/61fd4d7d-742d-4d50-b08e-7809b23001a1/resourceGroups/rg1/providers/Microsoft.Network/virtualNetworks/vnet1/subnets/subnet1"
    network_security_group_id = azurerm_network_security_group.nsg.id
  }

resource "azurerm_network_interface" "nic" {
  name                = "nic1"
  location            = "westus"
  resource_group_name = "rg1"

  ip_configuration {
    name                          = "internal"
    subnet_id                     = "/subscriptions/61fd4d7d-742d-4d50-b08e-7809b23001a1/resourceGroups/rg1/providers/Microsoft.Network/virtualNetworks/vnet1/subnets/subnet1"
    private_ip_address_allocation = "Dynamic"
  }
}






resource "azurerm_windows_virtual_machine" "vm" {
  name                = "windowmachine"
  resource_group_name = "rg1"
  location            = "westus"
  size                = "Standard_D4s_v3"
  admin_username      = "adminuser"
  admin_password      = "Ericsson@123"
  patch_mode = "AutomaticByPlatform"
  network_interface_ids = [
    azurerm_network_interface.nic.id,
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