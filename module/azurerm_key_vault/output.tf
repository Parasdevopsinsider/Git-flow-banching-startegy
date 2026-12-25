output "key_vault_ids" {
  description = "IDs of the key vaults created"
  value       = { for key, kv in azurerm_key_vault.kv : key => kv.id }
}
