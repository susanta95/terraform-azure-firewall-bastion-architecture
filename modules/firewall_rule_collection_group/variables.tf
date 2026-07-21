variable "name" {
  description = "Name of Rule Collection Group Name"
  type = string
}

variable "firewall_policy_id" {
  description = "ID of the Firewall Policy"
  type = string
}

variable "priority" {
  description = "Priority of the Rule Collection Group"
  type = number
}

variable "network_rule_collections" {
  type = map(object({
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
}

variable "application_rule_collections" {
    type = map(object({
        name     = string
        action   = string
        priority = number
        rules    = map(object({
        name             = string
        source_addresses = list(string)
        destination_fqdns = list(string)
        protocols        = list(object({
            type = string
            port = number
        }))
        }))
    }))
  
}