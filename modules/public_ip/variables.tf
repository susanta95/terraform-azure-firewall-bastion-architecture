variable "name" {
  description = "Name of the public IP address."
  type        = string  
}

variable "location" {
  description = "The location of the public IP address."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "allocation_method" {
  description = "The allocation method for the public IP address."
  type        = string
}

variable "sku" {
  description = "The SKU for the public IP address."
  type        = string
}