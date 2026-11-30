output "az_resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "az_resource_group_location" {
  value = azurerm_resource_group.this.location
}
