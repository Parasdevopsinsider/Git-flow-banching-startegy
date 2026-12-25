data "azurerm_network_interface" "nic" {
  for_each = var.virtual_machines

  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}

data "azurerm_key_vault" "kv" {
  for_each = var.virtual_machines

  name                = each.value.kv_name
  resource_group_name = each.value.rg_name
}

data "azurerm_key_vault_secret" "secret" {
  for_each = var.virtual_machines
  name         = each.value.secret_name
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
}