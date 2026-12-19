variable "resource_groups" {
  description = "Resource groups to create, keyed by a stable name."
  type = map(object({
    name     = string
    location = string
  }))
}