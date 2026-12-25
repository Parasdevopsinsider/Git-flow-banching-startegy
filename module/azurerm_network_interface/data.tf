data "azurerm_subnet" "subnet" {
  for_each = var.network_interfaces

  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "public_ip1" {
  for_each = var.network_interfaces
  name                = each.value.public_ip_name
  resource_group_name = each.value.rg_name
}