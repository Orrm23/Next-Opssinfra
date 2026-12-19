output "resource_groups" {
  value = module.resource_group.resource_groups
}

output "virtual_networks" {
  value = module.virtual_network.virtual_networks
}

output "subnets" {
  value = module.subnets.subnets
}

output "virtual_machines" {
  value = module.virtual_machines.virtual_machines
}
