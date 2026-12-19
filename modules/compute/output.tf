output "virtual_machines" {
  value = { for key, vm in azurerm_linux_virtual_machine.vm : key => {
    id         = vm.id
    name       = vm.name
    private_ip = azurerm_network_interface.nic[key].private_ip_address
  } }
}
