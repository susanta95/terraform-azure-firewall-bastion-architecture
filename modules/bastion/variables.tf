variable "name" {
  description = "Name of Azure Bastion Host"
  type = string
}

variable "resource_group_name" {
  description = "Name of the resource group where the Azure Bastion Host will be created"
  type = string
}

variable "location" {
  description = "Location of the Azure Bastion Host"
  type = string
}

variable "subnet_id" {
  description = "ID of the subnet where the Azure Bastion Host will be deployed"
  type = string
}
variable "public_ip_address_id" {
  description = "ID of the public IP address associated with the Azure Bastion Host"
  type = string
}

variable "ip_configuration_name" {
  description = "Name of the IP configuration for the Azure Bastion Host"
  type = string
}
