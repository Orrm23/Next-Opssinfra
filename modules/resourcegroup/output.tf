output "resource_groups" {
  value = { for key, rg in azurerm_resource_group.rg : key => {
    name     = rg.name
    location = rg.location
  } }
}
