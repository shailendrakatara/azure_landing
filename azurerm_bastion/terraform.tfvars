basionsubnet = {
    basionsubnet = {
        name          = "AzureBastionSubnet"
  resource_group_name  = "rg1"
  virtual_network_name = "vnet1"
  address_prefixes     = ["10.0.3.0/26"]

    }
  }

pip = {
  basionsubnet = {
    name                = "shaipip"
    location            = "westus"
    resource_group_name = "rg1"
    allocation_method   = "Static"
    sku                 = "Standard"

  }
}

basion1 = {
    basionsubnet = {
       name                = "basionshai"
  location            = "westus"
  resource_group_name = "rg1"



    } 
  }