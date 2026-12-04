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

output "virtual_network_name" {
  description = "Production virtual network"
  value       = azurerm_virtual_network.main.name
}

output "app_subnet_id" {
  description = "App Service integration subnet ID"
  value       = azurerm_subnet.app.id
}

output "data_subnet_id" {
  description = "PostgreSQL subnet ID"
  value       = azurerm_subnet.data.id
}

output "postgres_private_dns_zone" {
  description = "Private Link DNS zone for PostgreSQL"
  value       = azurerm_private_dns_zone.postgres_private_link.name
}

output "storage_account_name" {
  description = "Storage account for CSV reports"
  value       = azurerm_storage_account.reports.name
}

output "reports_container_name" {
  description = "Private reports container"
  value       = azurerm_storage_container.reports.name
}

output "postgres_server_name" {
  description = "Existing PostgreSQL server name"
  value       = data.azurerm_postgresql_flexible_server.existing.name
}

output "postgres_fqdn" {
  description = "PostgreSQL fully qualified domain name"
  value       = data.azurerm_postgresql_flexible_server.existing.fqdn
}

output "database_name" {
  description = "Application database name"
  value       = var.database_name
}

output "private_endpoint_subnet_id" {
  description = "Private endpoint subnet ID"
  value       = azurerm_subnet.private_endpoints.id
}

output "postgres_private_endpoint_id" {
  description = "PostgreSQL private endpoint ID"
  value       = azurerm_private_endpoint.postgres.id
}

output "postgres_private_ip" {
  description = "PostgreSQL private endpoint IP address"
  value       = azurerm_private_endpoint.postgres.private_service_connection[0].private_ip_address
}