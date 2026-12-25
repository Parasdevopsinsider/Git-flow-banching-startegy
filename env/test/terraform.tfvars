rg_test = {
  rg1 = {
    rg_name     = "rg-test-001"
    rg_location = "East US"
    rg_tags = {
      environment = "test"
      owner       = "team-a"
    }
  }
}

vnet_test = {
  vnet1 = {
    vnet_name     = "vnet-test-001"
    rg_name       = "rg-test-001"
    location      = "East US"
    address_space = ["10.20.0.0/16"]
    tags = {
      environment = "test"
    }
  }
}

subnet_test = {
  subnet1 = {
    subnet_name      = "subnet-test-001"
    rg_name          = "rg-test-001"
    vnet_name        = "vnet-test-001"
    address_prefixes = ["10.20.1.0/24"]
  }
}

public_ip_test = {
  pip1 = {
    pip_name          = "pip-test-001"
    rg_name           = "rg-test-001"
    location          = "East US"
    allocation_method = "Static"
    sku               = "Standard"
    tags = {
      environment = "test"
    }
  }
}

nsg_test = {
  nsg1 = {
    nsg_name    = "nsg-test-001"
    rg_name     = "rg-test-001"
    vnet_name   = "vnet-test-001"
    subnet_name = "subnet-test-001"
    location    = "East US"
    tags = {
      environment = "test"
    }
  }
}

nic_test = {
  nic1 = {
    nic_name              = "nic-test-001"
    rg_name               = "rg-test-001"
    location              = "East US"
    subnet_name           = "subnet-test-001"
    vnet_name             = "vnet-test-001"
    public_ip_name        = "pip-test-001"
    private_ip_address    = "10.20.1.10"
    private_ip_allocation = "Static"
    nsg_name              = "nsg-test-001"
    tags = {
      environment = "test"
    }
  }
}

vm_test = {
  vm1 = {
    vm_name              = "vm-test-001"
    rg_name              = "rg-test-001"
    location             = "East US"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    nic_name             = "nic-test-001"
    kv_name              = "kvtest001"
    secret_name          = "vm-admin-password"
    os_disk_name         = "vm-test-001-osdisk"
    os_disk_caching      = "ReadWrite"
    os_disk_storage_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    image_version        = "latest"
    tags = {
      environment = "test"
    }
  }
}

key_vault_test = {
  kv1 = {
    kv_name                    = "kvtest001"
    rg_name                    = "rg-test-001"
    location                   = "East US"
    sku_name                   = "standard"
    soft_delete_retention_days = 7
    purge_protection_enabled   = false
    tags = {
      environment = "test"
    }
  }
}

key_vault_secret_test = {
  secret1 = {
    secret_name  = "vm-admin-password"
    kv_name      = "kvtest001"
    rg_name      = "rg-test-001"
    secret_value = "REPLACE_WITH_UNIQUE_STRONG_PASSWORD"
  }
}
