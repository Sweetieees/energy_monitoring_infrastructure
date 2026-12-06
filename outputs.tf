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

# ==========================================
# Key Vault Outputs
# ==========================================

output "key_vault_name" {
  description = "Azure Key Vault name"
  value       = azurerm_key_vault.main.name
}

output "key_vault_id" {
  description = "Azure Key Vault resource ID"
  value       = azurerm_key_vault.main.id
}

output "key_vault_uri" {
  description = "Azure Key Vault URI"
  value       = azurerm_key_vault.main.vault_uri
}

# ==========================================
# Backend Web App outputs
# ==========================================

output "backend_app_name" {
  description = "Name of the backend Azure Web App"
  value       = azurerm_linux_web_app.backend.name
}

output "backend_app_id" {
  description = "Resource ID of the backend Web App"
  value       = azurerm_linux_web_app.backend.id
}

output "backend_url" {
  description = "Public HTTPS URL of the backend API"
  value       = "https://${azurerm_linux_web_app.backend.default_hostname}"
}

output "backend_health_url" {
  description = "Backend health check endpoint"
  value       = "https://${azurerm_linux_web_app.backend.default_hostname}/api/health"
}

# ==========================================
# Frontend outputs
# ==========================================

output "frontend_app_name" {
  description = "Name of the frontend App Service"
  value       = azurerm_linux_web_app.frontend.name
}

output "frontend_app_id" {
  description = "Resource ID of the frontend App Service"
  value       = azurerm_linux_web_app.frontend.id
}

output "frontend_url" {
  description = "Public HTTPS URL of the frontend"
  value       = local.frontend_url
}
# ==========================================
# Azure Functions Outputs
# ==========================================

output "function_storage_account_name" {
  description = "Azure Functions runtime storage account"
  value       = azurerm_storage_account.functions.name
}

output "function_identity_id" {
  description = "Function managed identity resource ID"
  value       = azurerm_user_assigned_identity.functions.id
}

output "function_identity_client_id" {
  description = "Function managed identity client ID"
  value       = azurerm_user_assigned_identity.functions.client_id
}
output "function_app_name" {
  description = "Azure Function App name"
  value       = azurerm_linux_function_app.main.name
}

output "function_app_id" {
  description = "Azure Function App resource ID"
  value       = azurerm_linux_function_app.main.id
}

output "function_app_url" {
  description = "Azure Function App URL"
  value       = "https://${azurerm_linux_function_app.main.default_hostname}"
}

# ------------------------------------------------------------
# Monitoring outputs
# ------------------------------------------------------------

output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.main.id
}

output "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.main.name
}

output "log_analytics_workspace_customer_id" {
  description = "Workspace ID used for log queries"
  value       = azurerm_log_analytics_workspace.main.workspace_id
}

# ------------------------------------------------------------
# Application Insights outputs
# ------------------------------------------------------------

output "application_insights_id" {
  description = "Resource ID of Application Insights"
  value       = azurerm_application_insights.main.id
}

output "application_insights_name" {
  description = "Name of Application Insights"
  value       = azurerm_application_insights.main.name
}