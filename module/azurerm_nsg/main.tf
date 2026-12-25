resource "azurerm_network_security_group" "nsg" {
  for_each = var.network_security_groups

  name                = each.value.nsg_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  tags                = each.value.tags

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "nsg_association" {
  for_each = var.network_security_groups

  subnet_id = data.azurerm_subnet.subnet[each.key].id

  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}