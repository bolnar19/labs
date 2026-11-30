resource "azurerm_resource_group" "this" {
  name     = var.az_resource_group_name
  location = var.az_resource_group_location
}
