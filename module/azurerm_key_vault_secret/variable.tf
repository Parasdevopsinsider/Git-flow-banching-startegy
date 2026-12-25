variable "key_vault_secrets" {
  description = "Secrets to store in Key Vault"
  type = map(object({
    secret_name  = string
    kv_name      = string
    rg_name      = string
    secret_value = string
  }))
}