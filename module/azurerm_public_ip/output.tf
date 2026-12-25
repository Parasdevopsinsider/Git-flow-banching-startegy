output "public_ip_ids" {
  description = "IDs of the public IP addresses created"
  value       = { for key, pip in azurerm_public_ip.pip : key => pip.id }
}
