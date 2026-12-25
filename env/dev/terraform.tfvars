rg_dev = {
  rg1 = {
    rg_name     = "rg-dev-001"
    rg_location = "East US"
    rg_tags = {
      environment = "dev"
      owner       = "team-a"
    }
  }
}

vnet_dev = {
  vnet1 = {
    vnet_name     = "vnet-dev-001"
    rg_name       = "rg-dev-001"
    location      = "East US"
    address_space = ["10.10.0.0/16"]
    tags = {
      environment = "dev"
    }
  }
}

subnet_dev = {
  subnet1 = {
    subnet_name      = "subnet-dev-001"
    rg_name          = "rg-dev-001"
    vnet_name        = "vnet-dev-001"
    address_prefixes = ["10.10.1.0/24"]
  }
}

public_ip_dev = {
  pip1 = {
    pip_name          = "pip-dev-001"
    rg_name           = "rg-dev-001"
    location          = "East US"
    allocation_method = "Static"
    sku               = "Standard"
    tags = {
      environment = "dev"
    }
  }
}

nsg_dev = {
  nsg1 = {
    nsg_name    = "nsg-dev-001"
    rg_name     = "rg-dev-001"
    vnet_name   = "vnet-dev-001"
    subnet_name = "subnet-dev-001"
    location    = "East US"
    tags = {
      environment = "dev"
    }
  }
}

nic_dev = {
  nic1 = {
    nic_name              = "nic-dev-001"
    rg_name               = "rg-dev-001"
    location              = "East US"
    subnet_name           = "subnet-dev-001"
    vnet_name             = "vnet-dev-001"
    public_ip_name        = "pip-dev-001"
    private_ip_address    = "10.10.1.10"
    private_ip_allocation = "Static"
    nsg_name              = "nsg-dev-001"
    tags = {
      environment = "dev"
    }
  }
}

vm_dev = {
  vm1 = {
    vm_name              = "vm-dev-001"
    rg_name              = "rg-dev-001"
    location             = "East US"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    nic_name             = "nic-dev-001"
    kv_name              = "kvdev001"
    secret_name          = "vm-admin-password"
    os_disk_name         = "vm-dev-001-osdisk"
    os_disk_caching      = "ReadWrite"
    os_disk_storage_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    image_version        = "latest"
    tags = {
      environment = "dev"
    }
  }
}

key_vault_dev = {
  kv1 = {
    kv_name                    = "kvdev001"
    rg_name                    = "rg-dev-001"
    location                   = "East US"
    sku_name                   = "standard"
    soft_delete_retention_days = 7
    purge_protection_enabled   = false
    tags = {
      environment = "dev"
    }
  }
}

key_vault_secret_dev = {
  secret1 = {
    secret_name  = "vm-admin-password"
    kv_name      = "kvdev001"
    rg_name      = "rg-dev-001"
    secret_value = "Paras@1234"
  }
}
