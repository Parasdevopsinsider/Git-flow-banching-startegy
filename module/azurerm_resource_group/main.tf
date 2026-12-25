resource "azurerm_resource_group" "rg1" {
  for_each = var.resource_groups
  name     = each.value.rg_name
  location = each.value.rg_location
  tags     = each.value.rg_tags
}