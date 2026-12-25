resource "azurerm_virtual_network" "vnet" {
  for_each = var.virtual_networks

  name                = each.value.vnet_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  address_space       = each.value.address_space
  tags                = each.value.tags
}