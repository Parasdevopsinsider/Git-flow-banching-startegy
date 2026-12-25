variable "rg_test" {
  description = "Resource groups for the test environment"
  type = map(object({
    rg_name     = string
    rg_location = string
    rg_tags     = map(string)
  }))
}

variable "vnet_test" {
  description = "Virtual networks for the test environment"
  type = map(object({
    vnet_name     = string
    rg_name       = string
    location      = string
    address_space = list(string)
    tags          = map(string)
  }))
}

variable "subnet_test" {
  description = "Subnets for the test environment"
  type = map(object({
    subnet_name      = string
    rg_name          = string
    vnet_name        = string
    address_prefixes = list(string)
  }))
}

variable "public_ip_test" {
  description = "Public IP addresses for the test environment"
  type = map(object({
    pip_name          = string
    rg_name           = string
    location          = string
    allocation_method = string
    sku               = string
    tags              = map(string)
  }))
}

variable "nsg_test" {
  description = "Network security groups for the test environment"
  type = map(object({
    nsg_name    = string
    rg_name     = string
    vnet_name   = string
    subnet_name = string
    location    = string
    tags        = map(string)
  }))
}

variable "nic_test" {
  description = "Network interfaces for the test environment"
  type = map(object({
    nic_name              = string
    rg_name               = string
    location              = string
    subnet_name           = string
    vnet_name             = string
    public_ip_name        = optional(string)
    private_ip_address    = optional(string)
    private_ip_allocation = string
    nsg_name              = optional(string)
    tags                  = map(string)
  }))
}

variable "vm_test" {
  description = "Virtual machines for the test environment"
  type = map(object({
    vm_name              = string
    rg_name              = string
    location             = string
    size                 = string
    admin_username       = string
    nic_name             = string
    kv_name              = string
    secret_name          = string
    os_disk_name         = string
    os_disk_caching      = string
    os_disk_storage_type = string
    publisher            = string
    offer                = string
    sku                  = string
    image_version        = string
    tags                 = map(string)
  }))
}

variable "key_vault_test" {
  description = "Key vaults for the test environment"
  type = map(object({
    kv_name                    = string
    rg_name                    = string
    location                   = string
    sku_name                   = string
    soft_delete_retention_days = number
    purge_protection_enabled   = bool
    tags                       = map(string)
  }))
}

variable "key_vault_secret_test" {
  description = "Key vault secrets for the test environment"
  type = map(object({
    secret_name  = string
    kv_name      = string
    rg_name      = string
    secret_value = string
  }))
}
