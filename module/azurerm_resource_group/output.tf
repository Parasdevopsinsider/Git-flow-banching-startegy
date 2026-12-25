output "resource_groups" {
  description = "Names of the resource groups created"
  value       = { for key, rg in azurerm_resource_group.rg1 : key => rg.name }
}

output "resource_group_ids" {
  description = "IDs of the resource groups created"
  value       = { for key, rg in azurerm_resource_group.rg1 : key => rg.id }
}