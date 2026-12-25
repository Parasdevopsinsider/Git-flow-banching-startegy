variable "virtual_machines" {
  description = "Linux virtual machines to create"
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