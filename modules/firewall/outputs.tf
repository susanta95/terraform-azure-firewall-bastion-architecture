output "firewall_id" {
  description = "Azure Firewall ID"
  value       = azurerm_firewall.firewall.id
}

output "firewall_private_ip" {
  description = "Azure Firewall Private IP"
  value       = azurerm_firewall.firewall.ip_configuration[0].private_ip_address
}