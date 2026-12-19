variable "virtual_networks" {
  description = "Virtual networks to create, keyed by a stable name."
  type = map(object({
    name                = string
    resource_group_key  = string
    address_space       = list(string)
  }))
}

variable "resource_groups" {
  description = "Resource groups keyed by the same keys used by virtual_networks."
  type = map(object({
    name     = string
    location = string
  }))
}

variable "tags" {
  description = "Tags applied to each virtual network."
  type        = map(string)
  default     = {}
}
