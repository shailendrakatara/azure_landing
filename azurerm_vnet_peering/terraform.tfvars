peerings = {
  peer1to2 = {
    name                      = "peer1to2"
    resource_group_name       = "rg1"
    virtual_network_name      = "vnet1"
    remote_virtual_network_id = "/subscriptions/61fd4d7d-742d-4d50-b08e-7809b23001a1/resourceGroups/rg2/providers/Microsoft.Network/virtualNetworks/vnet2"
  }
}

vnetpeering2 = {
  peer2to1 = {
    name                      = "peer2to1"
    resource_group_name       = "rg2"
    virtual_network_name      = "vnet2"
    remote_virtual_network_id = "/subscriptions/61fd4d7d-742d-4d50-b08e-7809b23001a1/resourceGroups/rg1/providers/Microsoft.Network/virtualNetworks/vnet1"
  }
}