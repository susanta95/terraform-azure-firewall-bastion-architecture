variable "name" {
  description = "Name of Network Interface"
  type = string
}

variable "resource_group_name" {
  description = "Name of the resource group where the Network Interface will be created"
  type = string
}

variable "location" {
  description = "Location of the Network Interface"
  type = string
}
variable "subnet_id" {
  description = "ID of the subnet where the Network Interface will be created"
  type = string
}
variable "private_ip_address_allocation" {
  description = "Private IP address allocation method for the Network Interface"
  type = string
}
variable "ip_configuration_name" {
  description = "Name of the IP configuration for the Network Interface"
  type = string
}