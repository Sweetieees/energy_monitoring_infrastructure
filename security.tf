# ==========================================
# Backend Managed Identity
# ==========================================

resource "azurerm_user_assigned_identity" "backend" {
  name                = "id-${local.name_prefix}-backend"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = local.common_tags
}

# ==========================================
# Frontend Managed Identity
# ==========================================

resource "azurerm_user_assigned_identity" "frontend" {
  name                = "id-${local.name_prefix}-frontend"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = local.common_tags
}

# ==========================================
# ACR Pull Permissions
# ==========================================

resource "azurerm_role_assignment" "backend_acr_pull" {
  scope                = azurerm_container_registry.main.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_user_assigned_identity.backend.principal_id

  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "frontend_acr_pull" {
  scope                = azurerm_container_registry.main.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_user_assigned_identity.frontend.principal_id

  skip_service_principal_aad_check = true
}

# ==========================================
# Backend Blob Storage Permissions
# ==========================================

resource "azurerm_role_assignment" "backend_blob_contributor" {
  scope = "${azurerm_storage_account.reports.id}/blobServices/default/containers/${azurerm_storage_container.reports.name}"

  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_user_assigned_identity.backend.principal_id

  skip_service_principal_aad_check = true
}
# ==========================================
# Azure Key Vault
# ==========================================

resource "azurerm_key_vault" "main" {
  name                = "kvenergy${local.resource_suffix}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tenant_id = data.azurerm_client_config.current.tenant_id
  sku_name  = "standard"

  rbac_authorization_enabled = true

  soft_delete_retention_days = 7
  purge_protection_enabled   = true

  public_network_access_enabled = true

  tags = local.common_tags
}

# ==========================================
# Key Vault Administrator Permissions
# ==========================================

resource "azurerm_role_assignment" "key_vault_admin" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
}

# ==========================================
# Backend Key Vault Permissions
# ==========================================

resource "azurerm_role_assignment" "backend_key_vault_secrets" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.backend.principal_id

  skip_service_principal_aad_check = true
}