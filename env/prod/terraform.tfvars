rg_prod = {
  rg1 = {
    rg_name     = "rg-prod-001"
    rg_location = "East US"
    rg_tags = {
      environment = "prod"
      owner       = "team-a"
    }
  }
}

vnet_prod = {
  vnet1 = {
    vnet_name     = "vnet-prod-001"
    rg_name       = "rg-prod-001"
    location      = "East US"
    address_space = ["10.30.0.0/16"]
    tags = {
      environment = "prod"
    }
  }
}

subnet_prod = {
  subnet1 = {
    subnet_name      = "subnet-prod-001"
    rg_name          = "rg-prod-001"
    vnet_name        = "vnet-prod-001"
    address_prefixes = ["10.30.1.0/24"]
  }
}

public_ip_prod = {
  pip1 = {
    pip_name          = "pip-prod-001"
    rg_name           = "rg-prod-001"
    location          = "East US"
    allocation_method = "Static"
    sku               = "Standard"
    tags = {
      environment = "prod"
    }
  }
}

nsg_prod = {
  nsg1 = {
    nsg_name    = "nsg-prod-001"
    rg_name     = "rg-prod-001"
    vnet_name   = "vnet-prod-001"
    subnet_name = "subnet-prod-001"
    location    = "East US"
    tags = {
      environment = "prod"
    }
  }
}

nic_prod = {
  nic1 = {
    nic_name              = "nic-prod-001"
    rg_name               = "rg-prod-001"
    location              = "East US"
    subnet_name           = "subnet-prod-001"
    vnet_name             = "vnet-prod-001"
    public_ip_name        = "pip-prod-001"
    private_ip_address    = "10.30.1.10"
    private_ip_allocation = "Static"
    nsg_name              = "nsg-prod-001"
    tags = {
      environment = "prod"
    }
  }
}

vm_prod = {
  vm1 = {
    vm_name              = "vm-prod-001"
    rg_name              = "rg-prod-001"
    location             = "East US"
    size                 = "Standard_B2s"
    admin_username       = "azureuser"
    nic_name             = "nic-prod-001"
    kv_name              = "kvprod001"
    secret_name          = "vm-admin-password"
    os_disk_name         = "vm-prod-001-osdisk"
    os_disk_caching      = "ReadWrite"
    os_disk_storage_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    image_version        = "latest"
    tags = {
      environment = "prod"
    }
  }
}

key_vault_prod = {
  kv1 = {
    kv_name                    = "kvprod001"
    rg_name                    = "rg-prod-001"
    location                   = "East US"
    sku_name                   = "standard"
    soft_delete_retention_days = 90
    purge_protection_enabled   = true
    tags = {
      environment = "prod"
    }
  }
}

key_vault_secret_prod = {
  secret1 = {
    secret_name  = "vm-admin-password"
    kv_name      = "kvprod001"
    rg_name      = "rg-prod-001"
    secret_value = "REPLACE_WITH_UNIQUE_STRONG_PASSWORD"
  }
}
