data "azurerm_client_config" "current" {}

resource "azurerm_container_registry" "main" {
  name                = "acrenergy${substr(replace(data.azurerm_client_config.current.subscription_id, "-", ""), 0, 10)}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = false
  tags                = local.common_tags
}

resource "azurerm_role_assignment" "acr_push" {
  scope                = azurerm_container_registry.main.id
  role_definition_name = "AcrPush"
  principal_id         = data.azurerm_client_config.current.object_id
}

# ==========================================
# Existing App Service Plan
# ==========================================

data "azurerm_service_plan" "existing" {
  name                = var.existing_app_service_plan_name
  resource_group_name = var.existing_app_service_plan_resource_group
}

# ==========================================
# Application names
# ==========================================

locals {
  backend_app_name  = "api-energy-${local.resource_suffix}"
  frontend_app_name = "web-energy-${local.resource_suffix}"

  backend_url  = "https://${local.backend_app_name}.azurewebsites.net"
  frontend_url = "https://${local.frontend_app_name}.azurewebsites.net"
}

# ==========================================
# Backend Linux Web App
# ==========================================

resource "azurerm_linux_web_app" "backend" {
  name                = local.backend_app_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  service_plan_id     = data.azurerm_service_plan.existing.id

  https_only                    = true
  public_network_access_enabled = true

  virtual_network_subnet_id = azurerm_subnet.app.id

  # Backend managed identity
  identity {
    type = "UserAssigned"

    identity_ids = [
      azurerm_user_assigned_identity.backend.id
    ]
  }

  # Identity used to resolve Key Vault references
  key_vault_reference_identity_id = azurerm_user_assigned_identity.backend.id

  site_config {
    always_on           = true
    minimum_tls_version = "1.2"
    ftps_state          = "Disabled"

    health_check_path                 = "/api/health"
    health_check_eviction_time_in_min = 5

    vnet_route_all_enabled = true

    # Authenticate to ACR using managed identity
    container_registry_use_managed_identity = true

    container_registry_managed_identity_client_id = azurerm_user_assigned_identity.backend.client_id

    application_stack {
      docker_image_name   = "energycloud-backend:v2"
      docker_registry_url = "https://${azurerm_container_registry.main.login_server}"
    }
  }

  logs {
    detailed_error_messages = false
    failed_request_tracing  = false

    http_logs {
      file_system {
        retention_in_days = 3
        retention_in_mb   = 100
      }
    }
  }

  ftp_publish_basic_authentication_enabled       = false
  webdeploy_publish_basic_authentication_enabled = false

  app_settings = {
    WEBSITES_PORT                       = "8000"
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "false"

    # Key Vault references
    DATABASE_URL = "@Microsoft.KeyVault(SecretUri=${azurerm_key_vault.main.vault_uri}secrets/database-url)"

    INGESTION_API_KEY = "@Microsoft.KeyVault(SecretUri=${azurerm_key_vault.main.vault_uri}secrets/ingestion-api-key)"

    # Managed identity authentication
    AZURE_CLIENT_ID = azurerm_user_assigned_identity.backend.client_id

    # Azure Blob Storage
    AZURE_STORAGE_ACCOUNT_URL = azurerm_storage_account.reports.primary_blob_endpoint
    AZURE_STORAGE_CONTAINER   = "reports"

    # Cross-Origin Resource Sharing
    FRONTEND_ORIGINS = local.frontend_url

    # Application monitoring
    APPLICATIONINSIGHTS_CONNECTION_STRING = azurerm_application_insights.main.connection_string
    OTEL_SERVICE_NAME                     = "energycloud-backend"
  }

  tags = local.common_tags

  depends_on = [
    azurerm_role_assignment.backend_acr_pull,
    azurerm_role_assignment.backend_blob_contributor,
    azurerm_role_assignment.backend_key_vault_secrets,
    azurerm_private_endpoint.postgres,
    azurerm_private_dns_zone_virtual_network_link.postgres_private_link,
    azurerm_subnet_network_security_group_association.app
  ]

  lifecycle {
    ignore_changes = [
      tags["hidden-link: /app-insights-resource-id"],
      site_config[0].application_stack[0].docker_image_name
    ]
  }
}

# ==========================================
# Frontend Linux Web App
# ==========================================

resource "azurerm_linux_web_app" "frontend" {
  name                = local.frontend_app_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  service_plan_id     = data.azurerm_service_plan.existing.id

  https_only                    = true
  public_network_access_enabled = true

  # Frontend managed identity
  identity {
    type = "UserAssigned"

    identity_ids = [
      azurerm_user_assigned_identity.frontend.id
    ]
  }

  site_config {
    always_on           = true
    minimum_tls_version = "1.2"
    ftps_state          = "Disabled"

    health_check_path                 = "/"
    health_check_eviction_time_in_min = 5

    # Authenticate to ACR using managed identity
    container_registry_use_managed_identity = true

    container_registry_managed_identity_client_id = azurerm_user_assigned_identity.frontend.client_id

    application_stack {
      docker_image_name   = "energycloud-frontend:v2"
      docker_registry_url = "https://${azurerm_container_registry.main.login_server}"
    }
  }

  logs {
    detailed_error_messages = false
    failed_request_tracing  = false

    http_logs {
      file_system {
        retention_in_days = 3
        retention_in_mb   = 100
      }
    }
  }

  ftp_publish_basic_authentication_enabled       = false
  webdeploy_publish_basic_authentication_enabled = false

  app_settings = {
    WEBSITES_PORT                       = "8080"
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "false"
  }

  tags = local.common_tags

  depends_on = [
    azurerm_role_assignment.frontend_acr_pull
  ]

  lifecycle {
    ignore_changes = [
      site_config[0].application_stack[0].docker_image_name
    ]
  }
}