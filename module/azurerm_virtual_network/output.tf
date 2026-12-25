output "virtual_network_ids" {
  description = "IDs of the virtual networks created"
  value       = { for key, vnet in azurerm_virtual_network.vnet : key => vnet.id }
}
