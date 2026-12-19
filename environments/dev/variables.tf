variable "resource_groups" {
  type = map(object({ name = string, location = string }))
}

variable "virtual_networks" {
  type = map(object({
    name               = string
    resource_group_key = string
    address_space      = list(string)
  }))
}

variable "subnets" {
  type = map(object({
    name                = string
    resource_group_key  = string
    virtual_network_key = string
    address_prefixes    = list(string)
  }))
}

variable "virtual_machines" {
  type = map(object({
    name               = string
    resource_group_key = string
    size               = string
    admin_username     = string
    subnet_key         = string
  }))
}

variable "tags" {
  type = map(string)
}

variable "admin_password" {
  type      = string
  sensitive = true
}
