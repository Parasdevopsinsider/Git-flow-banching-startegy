output "virtual_machine_ids" {
  description = "IDs of the virtual machines created"
  value       = { for key, vm in azurerm_linux_virtual_machine.vm : key => vm.id }
}
