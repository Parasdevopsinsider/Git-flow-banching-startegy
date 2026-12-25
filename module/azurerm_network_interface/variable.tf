variable "network_interfaces" {
  description = "Network interfaces to create"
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