variable "network_security_groups" {
  description = "Network security groups to create"
  type = map(object({
    nsg_name = string
    rg_name  = string
    subnet_name = string
    vnet_name = string
    location = string
    tags     = map(string)
  }))
}