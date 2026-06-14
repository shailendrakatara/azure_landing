nsgs = {
windownsg = {
name = "mynsg1"
location = "westus"
resource_group_name = "rg1"
security_rule = [{
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
]
}

linuxnsg = {
name = "mynsg2"
location = "eastus"
resource_group_name = "rg2"
security_rule = [{
    name                       = "shai"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
]
}       
    }