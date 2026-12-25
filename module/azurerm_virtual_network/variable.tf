variable "virtual_networks" {
  description = "Virtual networks to create"
  type = map(object({
    vnet_name     = string
    rg_name       = string
    location      = string
    address_space = list(string)
    tags          = map(string)
  }))
}