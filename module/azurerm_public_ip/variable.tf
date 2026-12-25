variable "public_ips" {
  description = "Public IP addresses to create"
  type = map(object({
    pip_name          = string
    rg_name           = string
    location          = string
    allocation_method = string
    sku               = string
    tags              = map(string)
  }))
}