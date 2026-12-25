variable "key_vaults" {
  description = "Key vaults to create"
  type = map(object({
    kv_name                       = string
    rg_name                       = string
    location                      = string
    sku_name                      = string
    soft_delete_retention_days    = number
    purge_protection_enabled      = bool
    tags                          = map(string)
  }))
}