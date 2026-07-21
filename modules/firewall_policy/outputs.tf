output "firewall_policy_id" {
  description = "Firewall Policy ID"
  value = azurerm_firewall_policy.firewall_policy.id
}

output "firewall_policy_name" {
  description = "Firewall Policy Name"
  value = azurerm_firewall_policy.firewall_policy.name
}