# ==========================================
# Azure Functions Naming
# ==========================================

locals {
  function_app_name = "func-energy-${local.resource_suffix}"
}

# ==========================================
# Function Runtime Storage Account
# ==========================================

resource "azurerm_storage_account" "functions" {
  name                     = "stfuncenergy${local.resource_suffix}"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  access_tier              = "Hot"

  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false
  default_to_oauth_authentication = true

  tags = local.common_tags
}

# ==========================================
# Function Managed Identity
# ==========================================

resource "azurerm_user_assigned_identity" "functions" {
  name                = "id-${local.name_prefix}-functions"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = local.common_tags
}

# ==========================================
# Function Runtime Storage Permissions
# ==========================================

resource "azurerm_role_assignment" "functions_storage_blob" {
  scope                = azurerm_storage_account.functions.id
  role_definition_name = "Storage Blob Data Owner"
  principal_id         = azurerm_user_assigned_identity.functions.principal_id

  skip_service_principal_aad_check = true
}

# ==========================================
# Function Key Vault Permissions
# ==========================================

resource "azurerm_role_assignment" "functions_key_vault" {
  scope                = "${azurerm_key_vault.main.id}/secrets/ingestion-api-key"
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.functions.principal_id

  skip_service_principal_aad_check = true
}

# ==========================================
# Azure Linux Function App
# ==========================================

resource "azurerm_linux_function_app" "main" {
  name                = local.function_app_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  # Reuse the existing Linux B1 App Service Plan
  service_plan_id = data.azurerm_service_plan.existing.id

  storage_account_name          = azurerm_storage_account.functions.name
  storage_uses_managed_identity = true

  functions_extension_version = "~4"

  https_only                    = true
  public_network_access_enabled = true

  # User-assigned managed identity
  identity {
    type = "UserAssigned"

    identity_ids = [
      azurerm_user_assigned_identity.functions.id
    ]
  }

  # Identity used to resolve Key Vault references
  key_vault_reference_identity_id = azurerm_user_assigned_identity.functions.id

  site_config {
    always_on           = true
    minimum_tls_version = "1.2"
    ftps_state          = "Disabled"

    application_insights_connection_string = azurerm_application_insights.main.connection_string

    application_stack {
      python_version = "3.12"
    }
  }

  ftp_publish_basic_authentication_enabled       = false
  webdeploy_publish_basic_authentication_enabled = false

  app_settings = {
    # Backend API
    API_URL = local.backend_url

    # Secure ingestion API key
    INGESTION_API_KEY = "@Microsoft.KeyVault(SecretUri=${azurerm_key_vault.main.vault_uri}secrets/ingestion-api-key)"

    # Identity-based runtime storage
    AzureWebJobsStorage__credential = "managedidentity"
    AzureWebJobsStorage__clientId   = azurerm_user_assigned_identity.functions.client_id

    AZURE_CLIENT_ID = azurerm_user_assigned_identity.functions.client_id

    # Python remote build
    SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
    ENABLE_ORYX_BUILD              = "true"
  }

  lifecycle {
    ignore_changes = [
      app_settings["ENABLE_ORYX_BUILD"]
    ]
  }

  tags = local.common_tags

  depends_on = [
    azurerm_role_assignment.functions_storage_blob,
    azurerm_role_assignment.functions_key_vault,
    azurerm_linux_web_app.backend
  ]
}