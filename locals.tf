
locals {
  location = var.location
  tags     = var.tags
}

locals {
  virtual_networks = flatten([
    for vnet_name, vnet in var.virtual_network : [
      for subnet_name, subnet in vnet.subnets : {
        virtual_network_name = vnet_name
        subnet_name          = subnet_name
        address_prefixes     = subnet.address_prefixes
      }
    ]
  ])
}