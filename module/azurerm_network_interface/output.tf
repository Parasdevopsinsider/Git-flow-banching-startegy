output "network_interface_ids" {
  description = "IDs of the network interfaces created"
  value       = { for key, nic in azurerm_network_interface.nic : key => nic.id }
}
