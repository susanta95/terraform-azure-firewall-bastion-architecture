variable "name" {
  description = "Name of Route Table"
  type = string
}

variable "location" {
  description = "Location of Route Table"
  type = string
}

variable "resource_group_name" {
  description = "Resource group name for Route Table"
  type = string
}



variable "routes" {
  description = "Routes for Route Table"
  type = map(object({
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = optional(string)
  }))
}