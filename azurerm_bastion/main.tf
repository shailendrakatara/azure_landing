#azurerm bastion subnet
resource "azurerm_subnet" "basionsubnet" {
  for_each = var.basionsubnet
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes
}

# #azure basion service k liye phle public ip chaiye
resource "azurerm_public_ip" "basionpip" {
  for_each            = var.pip
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
}

# # # #created the azure basion host


resource "azurerm_bastion_host" "basion" {
  for_each = var.basion1
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  
  ip_configuration {
    name                 = "external"
    subnet_id =  azurerm_subnet.basionsubnet[each.key].id
    public_ip_address_id = azurerm_public_ip.basionpip[each.key].id
  }
}