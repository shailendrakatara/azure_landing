vnets = {
  vnet1 = {
    name                = "vnet1"
    location            = "westus"
    resource_group_name = "rg1"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "vnet2"
    location            = "eastus"
    resource_group_name = "rg2"
    address_space       = ["192.168.0.0/16"]
  }
}