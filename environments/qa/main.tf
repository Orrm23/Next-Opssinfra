
module "resource_group" {
  source = "../../modules/resourcegroup"
  rg     = var.resource_groups
}

module "virtual_network" {
  depends_on       = [module.resource_group]
  source           = "../../modules/virtualnetwork"
  virtual_networks = var.virtual_networks
}

module "subnets" {
  depends_on = [module.virtual_network]
  source     = "../../modules/subnet"
  subnet     = var.subnet
}

module "virtual_machines" {
  depends_on       = [module.subnets]
  source           = "../../modules/compute"
  virtual_machines = var.virtual_machines
}
