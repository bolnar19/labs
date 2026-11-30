module "resource-group" {

  source = "../../modules/resource-group"

  az_resource_group_name     = var.az_resource_group_name
  az_resource_group_location = var.az_resource_group_location

}
