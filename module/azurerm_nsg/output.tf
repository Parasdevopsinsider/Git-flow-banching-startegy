output "network_security_group_ids" {
  description = "IDs of the network security groups created"
  value       = { for key, nsg in azurerm_network_security_group.nsg : key => nsg.id }
}
