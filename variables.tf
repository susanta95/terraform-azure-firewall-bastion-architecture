variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "resource_group_name" {
  type = string
}

variable "virtual_network" {
  description = "Virtual networks and their subnets"
  type = map(object(
    {
        address_space = list(string)
        subnets       = map(object(
          {
            address_prefixes = list(string)
          }
        ))
    }
  ))
}

variable "network_security_groups" {
  description = "Network security groups and their rules"
  type = map(object(
    {
        name = string
        subnet_name = string
        rules    = map(object(
          {
            priority                   = number
            direction                  = string
            access                     = string
            protocol                   = string
            source_port_range          = string
            destination_port_range     = string
            source_address_prefix      = string
            destination_address_prefix = string
          }
        ))})
  )
}

variable "route_tables" {
  description = "Route tables and their routes"
  type = map(object(
    {
        name = string
        routes    = map(object(
          {
            address_prefix         = string
            next_hop_type          = string
            next_hop_in_ip_address = optional(string)
          }
        ))})
  )
}

variable "public_ip_details" {
  description = "Details for the public IP address"
  type = map(object(
    {
        name              = string
        allocation_method = string
        sku               = string
    }
  ))
}
    

variable "firewall_policy" {
  type = object({
    name = string
    sku  = string
  })
}
variable "firewall" {
  type = object({
    name                     = string
    sku_name                 = string
    sku_tier                 = string
    ip_configuration_name    = string
    subnet_name               = string
    public_ip_key   = string
  })
}

variable "firewall_rule_collection_group" {
  type = object({
    name = string
    priority = number
    network_rule_collections = map(object({
      name     = string
      action   = string
      priority = number
      rules    = map(object({
        name                  = string
        source_addresses      = list(string)
        destination_addresses = list(string)
        destination_ports     = list(string)
        protocols             = list(string)
      }))
    }))
    application_rule_collections = map(object({
      name     = string
      action   = string
      priority = number
      rules    = map(object({
        name              = string
        source_addresses  = list(string)
        destination_fqdns = list(string)
        protocols         = list(object({
          type = string
          port = number
        }))
      }))
    }))
  })
}

variable "bastion" {
  type = object({
    name                     = string
    ip_configuration_name    = string
    subnet_name               = string
    public_ip_address_key   = string
  })
}

variable "nic" {
  type = map(object({
    name                     = string
    ip_configuration_name    = string
    subnet_name               = string
    private_ip_address_allocation = string
  }))
}

variable "windows_vm" {
  type = map(object({
    name                     = string
    size                     = string
    admin_username           = string
    admin_password           = string
    network_interface_keys = string
    os_disk                  = object({
      name              = string
      caching           = string
      storage_account_type = string
    })
    source_image_reference   = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
  }))
  
}

variable "linux_vm" {
  type = map(object({
    name                     = string
    size                     = string
    admin_username           = string
    admin_password           = string
    network_interface_keys   = string
    os_disk                  = object({
      name              = string
      caching           = string
      storage_account_type = string
    })
    source_image_reference   = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
  }))
}