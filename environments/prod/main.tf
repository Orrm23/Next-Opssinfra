
module "resource_group" {
  source          = "../../modules/resourcegroup"
  resource_groups = var.resource_groups
}

module "virtual_network" {
  source           = "../../modules/virtualnetwork"
  virtual_networks = var.virtual_networks
  resource_groups  = var.resource_groups
  tags             = var.tags

  depends_on = [module.resource_group]
}

module "subnets" {
  source           = "../../modules/subnet"
  subnets          = var.subnets
  resource_groups  = var.resource_groups
  virtual_networks = module.virtual_network.virtual_networks

  depends_on = [module.virtual_network, module.resource_group]
}

module "virtual_machines" {
  source           = "../../modules/compute"
  virtual_machines = var.virtual_machines
  resource_groups  = var.resource_groups
  subnets          = var.subnets
  virtual_networks = module.virtual_network.virtual_networks
  admin_password   = var.admin_password
  tags             = var.tags

  depends_on = [module.subnets]
}
