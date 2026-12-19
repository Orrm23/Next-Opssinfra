output "virtual_networks" {
  value = { for key, vnet in azurerm_virtual_network.vnet : key => {
    id   = vnet.id
    name = vnet.name
  } }
}
