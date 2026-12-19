variable "virtual_machines" {
  description = "Linux virtual machines to create, keyed by a stable name."
  type = map(object({
    name               = string
    resource_group_key = string
    size               = string
    admin_username     = string
    subnet_key         = string
  }))
}

variable "resource_groups" {
  type = map(object({ name = string, location = string }))
}

variable "subnets" {
  type = map(object({
    name                = string
    resource_group_key  = string
    virtual_network_key = string
    address_prefixes    = list(string)
  }))
}

variable "virtual_networks" {
  type = map(object({ id = string, name = string }))
}

variable "admin_password" {
  description = "Admin password for the Linux VMs. Supply through a secret variable source."
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags applied to each VM and network interface."
  type        = map(string)
  default     = {}
}
