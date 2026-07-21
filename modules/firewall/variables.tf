variable "name" {
  description = "Name of Firewall"
  type = string
}

variable "resource_group_name" {
  description = "Name of the resource group where the Firewall will be created"
  type = string
}

variable "location" {
  description = "Location of the Firewall"
  type = string
}

variable "sku_name" {
  description = "Name of the SKU for the Firewall"
  type = string
}

variable "sku_tier" {
  description = "Tier of the SKU for the Firewall"
  type = string
}

variable "ip_configuration_name" {
  description = "Name of the IP configuration for the Firewall"
  type = string
}

variable "subnet_id" {
  description = "ID of the subnet where the Firewall will be deployed"
  type = string
}

variable "public_ip_address_id" {
  description = "ID of the public IP address for the Firewall"
  type = string
}

variable "firewall_policy_id" {
  description = "ID of the Firewall Policy to associate with the Firewall"
  type = string
}