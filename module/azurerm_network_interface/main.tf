resource "azurerm_network_interface" "nic" {
  for_each = var.network_interfaces

  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  tags                = each.value.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = each.value.private_ip_allocation
    public_ip_address_id          = data.azurerm_public_ip.public_ip1[each.key].id
  }
}

