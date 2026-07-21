variable "name" {
    description = "The name of the  Linux virtual machine."
  type = string
}

variable "computer_name" {
    description = "The computer name of the Linux virtual machine."
  type = string
}

variable "location" {
    description = "The location of the Linux virtual machine."
  type = string
}

variable "resource_group_name" {
    description = "The name of the resource group."
  type = string
}

variable "size" {
    description = "The size of the Linux virtual machine."
  type = string
}

variable "admin_username" {
    description = "The username of the administrator account."
  type = string
}

variable "admin_password" {
    description = "The password of the administrator account."
  type = string
  sensitive = true
}

variable "nic_id" {
    description = "The ID of the network interface."
  type = string
}

variable "tags" {
    description = "A map of tags to assign to the Linux virtual machine."
  type = map(string)
}

variable "os_disk" {
    description = "The configuration for the OS disk."
  type = object({
    caching              = string
    storage_account_type = string
  })
}

variable "image" {
    description = "The configuration for the source image."
  type = object({
    publisher = string
    offer     = string
    sku        = string
    version    = string
  })
}