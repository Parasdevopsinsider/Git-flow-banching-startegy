module "resource_group" {
  source          = "../../module/azurerm_resource_group"
  resource_groups = var.rg_prod
}

module "virtual_network" {
  source = "../../module/azurerm_virtual_network"

  virtual_networks = var.vnet_prod
  depends_on       = [module.resource_group]
}

module "subnet" {
  source = "../../module/azurerm_subnet"

  subnets    = var.subnet_prod
  depends_on = [module.resource_group, module.virtual_network]
}

module "public_ip" {
  source = "../../module/azurerm_public_ip"

  public_ips = var.public_ip_prod
  depends_on = [module.resource_group]
}

module "network_security_group" {
  source = "../../module/azurerm_nsg"

  network_security_groups = var.nsg_prod
  depends_on              = [module.resource_group]
}

module "network_interface" {
  source = "../../module/azurerm_network_interface"

  network_interfaces = var.nic_prod
  depends_on         = [module.subnet, module.public_ip, module.network_security_group]
}

module "virtual_machine" {
  source = "../../module/azurerm_virtual_machine"

  virtual_machines = var.vm_prod
  depends_on       = [module.network_interface]
}

module "key_vault" {
  source = "../../module/azurerm_key_vault"

  key_vaults = var.key_vault_prod
  depends_on = [module.resource_group]
}

module "key_vault_secret" {
  source = "../../module/azurerm_key_vault_secret"

  key_vault_secrets = var.key_vault_secret_prod
  depends_on        = [module.key_vault]
}
