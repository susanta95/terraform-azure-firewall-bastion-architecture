variable "name" {
  description = "Name of Virtual Network"
  type = string
}
variable "address_space" {
  description = "Address space for the Virtual Network"
  type = list(string)
}
variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "location" {
  description = "Azure Region"
  type        = string
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
}