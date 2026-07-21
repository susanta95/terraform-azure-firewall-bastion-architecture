output "public_ip_address" {
  description = "The public IP address of the resource."
  value       = azurerm_public_ip.pip.ip_address
}
output "public_ip_id" {
  description = "The ID of the public IP resource."
  value       = azurerm_public_ip.pip.id
}
