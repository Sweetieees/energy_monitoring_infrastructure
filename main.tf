locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = {
    owner       = var.owner
    project     = var.project_name
    environment = var.environment
  }
}

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}