data "azurerm_key_vault" "kv" {
  for_each = var.key_vault_secrets

  name                = each.value.kv_name
  resource_group_name = each.value.rg_name
}