output "resource_group_name" {
  description = "Name of the production resource group"
  value       = azurerm_resource_group.main.name
}

output "resource_group_location" {
  description = "Azure deployment region"
  value       = azurerm_resource_group.main.location
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}

output "container_registry_name" {
  description = "Name of the Azure Container Registry"
  value       = azurerm_container_registry.main.name
}

output "container_registry_login_server" {
  description = "Login server of the Azure Container Registry"
  value       = azurerm_container_registry.main.login_server
}