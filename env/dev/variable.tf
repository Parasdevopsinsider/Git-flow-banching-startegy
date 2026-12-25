variable "rg_dev" {
  description = "Resource groups for the development environment"
  type = map(object({
    rg_name     = string
    rg_location = string
    rg_tags     = map(string)
  }))
}

variable "vnet_dev" {
  description = "Virtual networks for the development environment"
  type = map(object({
    vnet_name     = string
    rg_name       = string
    location      = string
    address_space = list(string)
    tags          = map(string)
  }))
}

variable "subnet_dev" {
  description = "Subnets for the development environment"
  type = map(object({
    subnet_name      = string
    rg_name          = string
    vnet_name        = string
    address_prefixes = list(string)
  }))
}

variable "public_ip_dev" {
  description = "Public IP addresses for the development environment"
  type = map(object({
    pip_name          = string
    rg_name           = string
    location          = string
    allocation_method = string
    sku               = string
    tags              = map(string)
  }))
}

variable "nsg_dev" {
  description = "Network security groups for the development environment"
  type = map(object({
    nsg_name    = string
    rg_name     = string
    vnet_name   = string
    subnet_name = string
    location    = string
    tags        = map(string)
  }))
}

variable "nic_dev" {
  description = "Network interfaces for the development environment"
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

variable "vm_dev" {
  description = "Virtual machines for the development environment"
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

variable "key_vault_dev" {
  description = "Key vaults for the development environment"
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

variable "key_vault_secret_dev" {
  description = "Key vault secrets for the development environment"
  type = map(object({
    secret_name  = string
    kv_name      = string
    rg_name      = string
    secret_value = string
  }))
}