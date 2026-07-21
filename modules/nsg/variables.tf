variable "name" {
  description = "Name of NSG"
  type = string
}
variable "location" {
  description = "Location of NSG"
  type = string
}

variable "resource_group_name" {
  description = "Resource group name for NSG"
  type = string
}

variable "tags" {
  description = "Tags for NSG"
  type = map(string)
}
 variable "rules" {
  description = "NSG rules"
  type = map(object({
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
 }