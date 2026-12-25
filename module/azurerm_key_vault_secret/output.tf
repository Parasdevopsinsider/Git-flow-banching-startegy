output "key_vault_secret_ids" {
  description = "IDs of the Key Vault secrets created"
  value       = { for key, secret in azurerm_key_vault_secret.secret : key => secret.id }
  sensitive = true
}
