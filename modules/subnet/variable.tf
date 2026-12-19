variable "subnets" {
  description = "Subnets to create, keyed by a stable name."
  type = map(object({
    name                 = string
    resource_group_key   = string
    virtual_network_key  = string
    address_prefixes     = list(string)
  }))
}

variable "resource_groups" {
  type = map(object({ name = string, location = string }))
}

variable "virtual_networks" {
  type = map(object({ id = string, name = string }))
}
