resource "azurerm_resource_group" "resourcegroup" {
  for_each = var.rgs
  name     = each.key
  location = each.value
}