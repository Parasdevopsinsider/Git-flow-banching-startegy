output "subnet_ids" {
  description = "IDs of the subnets created"
  value       = { for key, subnet in azurerm_subnet.subnet : key => subnet.id }
}
