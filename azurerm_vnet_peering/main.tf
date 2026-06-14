resource "azurerm_virtual_network_peering" "vnetpeering" {
  for_each                  = var.peerings
  name                      = each.value.name
  resource_group_name       = each.value.resource_group_name
  virtual_network_name      = each.value.virtual_network_name
  remote_virtual_network_id = each.value.remote_virtual_network_id
}
resource "azurerm_virtual_network_peering" "vnetpeering2" {
  for_each                  = var.vnetpeering2
  name                      = each.value.name
  resource_group_name       = each.value.resource_group_name
  virtual_network_name      = each.value.virtual_network_name
  remote_virtual_network_id = each.value.remote_virtual_network_id
}