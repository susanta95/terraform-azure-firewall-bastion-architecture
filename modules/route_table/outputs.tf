

output "rt_ids" {
  value = azurerm_route_table.rt[*].id
}

output "rt_name" {
  value = azurerm_route_table.rt.name
}