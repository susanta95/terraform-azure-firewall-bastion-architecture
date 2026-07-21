module "resource_group" {
  source = "./modules/resource_group"

  resource_group_name = var.resource_group_name
  location            = local.location
  tags                = local.tags
}

module "virtual_network" {
  source = "./modules/virtual_network"
  for_each = var.virtual_network
  name                 = each.key
  address_space        = each.value.address_space
  resource_group_name  = module.resource_group.resource_group_name
  location             = local.location
  tags                 = local.tags
}

module "subnet" {
  source = "./modules/subnet"
  for_each = { for subnet in local.virtual_networks : subnet.subnet_name => subnet }
  name                 = each.value.subnet_name
  resource_group_name  = module.resource_group.resource_group_name
  virtual_network_name = module.virtual_network[each.value.virtual_network_name].vnet_name
  address_prefixes     = each.value.address_prefixes
}

module "nsg" {
  source = "./modules/nsg"
  for_each = var.network_security_groups
  name                = each.value.name
  location            = local.location
  resource_group_name = module.resource_group.resource_group_name
  tags                = local.tags
  rules = each.value.rules
}

module "route_table" {
  source = "./modules/route_table"
  for_each = var.route_tables
  name                = each.key
  location            = local.location
  resource_group_name = module.resource_group.resource_group_name
  routes              = each.value.routes
}

module "public_ip" {
  source = "./modules/public_ip"
  for_each = var.public_ip_details
  name                 = each.value.name
  location             = local.location
  resource_group_name  = module.resource_group.resource_group_name
  allocation_method    = each.value.allocation_method
  sku                  = each.value.sku
}

module "firewall_policy" {
  source = "./modules/firewall_policy"
  name                = var.firewall_policy.name
  resource_group_name = module.resource_group.resource_group_name
  location            = local.location
  sku                 = var.firewall_policy.sku
}

module "firewall" {
  source = "./modules/firewall"
  name                = var.firewall.name
  location            = local.location
  resource_group_name = module.resource_group.resource_group_name
  sku_name            = var.firewall.sku_name
  sku_tier            = var.firewall.sku_tier
  ip_configuration_name = var.firewall.ip_configuration_name
  subnet_id            = module.subnet[var.firewall.subnet_name].subnet_id
  public_ip_address_id = module.public_ip[var.firewall.public_ip_key].public_ip_id
  firewall_policy_id   = module.firewall_policy.firewall_policy_id
}

module "firewall_rule_collection_group" {
  source = "./modules/firewall_rule_collection_group"
  name                = var.firewall_rule_collection_group.name
  firewall_policy_id  = module.firewall_policy.firewall_policy_id
  priority            = var.firewall_rule_collection_group.priority
  application_rule_collections = var.firewall_rule_collection_group.application_rule_collections
  network_rule_collections     = var.firewall_rule_collection_group.network_rule_collections
}

module "bastion" {
  source = "./modules/bastion"
  name                = var.bastion.name
  location            = local.location
  resource_group_name = module.resource_group.resource_group_name
  ip_configuration_name = var.bastion.ip_configuration_name
  subnet_id            = module.subnet[var.bastion.subnet_name].subnet_id
  public_ip_address_id = module.public_ip[var.bastion.public_ip_address_key].public_ip_id
}

module "nic" {
  source = "./modules/nic"
  for_each = var.nic
  name                = each.value.name
  location            = local.location
  resource_group_name = module.resource_group.resource_group_name
  ip_configuration_name = each.value.ip_configuration_name
  subnet_id            = module.subnet[each.value.subnet_name].subnet_id
  private_ip_address_allocation = each.value.private_ip_address_allocation
}

module "windows_vm" {
  source = "./modules/windows_vm"
  for_each = var.windows_vm
  name                = each.value.name
  computer_name       = each.value.name
  location            = local.location
  resource_group_name = module.resource_group.resource_group_name
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password
  network_interface_ids = [module.nic[each.value.network_interface_keys].nic_id]
  os_disk             = each.value.os_disk
  source_image_reference = each.value.source_image_reference
}

module "linux_vm" {
  source = "./modules/linux_vm"
  for_each = var.linux_vm
  name                = each.value.name
  computer_name       = each.value.name
  location            = local.location
  resource_group_name = module.resource_group.resource_group_name
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password
  nic_id              = module.nic[each.value.network_interface_keys].nic_id
  os_disk             = each.value.os_disk
  image               = each.value.source_image_reference
  tags                = local.tags
}