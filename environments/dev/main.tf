
module "resource_group" {
  source = "../../modules/resourcegroup"
  resource_groups    = var.resource_groups
}

module "virtual_network" {
  source           = "../../modules/virtualnetwork"
  virtual_networks = var.virtual_networks

  depends_on = [module.resource_group]
}

module "subnets" {
  source           = "../../modules/subnet"
  subnets          = var.subnets

  depends_on = [module.virtual_network,module.resource_group]
}

module "virtual_machines" {
  source           = "../../modules/compute"
  virtual_machines = var.virtual_machines
  depends_on = [module.subnets,module.nic]
}