variable "name" {
  description = "Name of Firewall Policy"
  type = string
}

variable "resource_group_name" {
  description = "Name of the resource group where the Firewall Policy will be created"
  type = string
}
variable "location" {
  description = "Location of the Firewall Policy"
  type = string
}
variable "sku" {
  description = "SKU of the Firewall Policy"
  type = string
}