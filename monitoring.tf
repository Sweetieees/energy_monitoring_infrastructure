# ============================================================
# EnergyCloud - Monitoring and Observability
# ============================================================

# ------------------------------------------------------------
# Log Analytics Workspace
# ------------------------------------------------------------

resource "azurerm_log_analytics_workspace" "main" {
  name                = "law-energycloud-${var.environment}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  sku               = "PerGB2018"
  retention_in_days = 30
  daily_quota_gb    = 0.1

  tags = local.common_tags
}

# ------------------------------------------------------------
# Application Insights
# ------------------------------------------------------------

resource "azurerm_application_insights" "main" {
  name                = "appi-energycloud-${var.environment}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  application_type = "web"
  workspace_id     = azurerm_log_analytics_workspace.main.id

  retention_in_days    = 90
  daily_data_cap_in_gb = 0.1

  daily_data_cap_notifications_enabled = true

  tags = local.common_tags
}

# ------------------------------------------------------------
# Backend diagnostic settings
# ------------------------------------------------------------

resource "azurerm_monitor_diagnostic_setting" "backend" {
  name                       = "diag-energycloud-backend"
  target_resource_id         = azurerm_linux_web_app.backend.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  enabled_log {
    category = "AppServiceHTTPLogs"
  }

  enabled_log {
    category = "AppServiceConsoleLogs"
  }

  enabled_log {
    category = "AppServicePlatformLogs"
  }
}

# ------------------------------------------------------------
# Frontend diagnostic settings
# ------------------------------------------------------------

resource "azurerm_monitor_diagnostic_setting" "frontend" {
  name                       = "diag-energycloud-frontend"
  target_resource_id         = azurerm_linux_web_app.frontend.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  enabled_log {
    category = "AppServiceHTTPLogs"
  }

  enabled_log {
    category = "AppServicePlatformLogs"
  }
}

# ------------------------------------------------------------
# Azure Functions diagnostic settings
# ------------------------------------------------------------

resource "azurerm_monitor_diagnostic_setting" "functions" {
  name                       = "diag-energycloud-functions"
  target_resource_id         = azurerm_linux_function_app.main.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  enabled_log {
    category = "FunctionAppLogs"
  }
}

# ------------------------------------------------------------
# PostgreSQL diagnostic settings
# ------------------------------------------------------------

resource "azurerm_monitor_diagnostic_setting" "postgres" {
  name                       = "diag-energycloud-postgres"
  target_resource_id         = data.azurerm_postgresql_flexible_server.existing.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  log_analytics_destination_type = "Dedicated"

  enabled_log {
    category = "PostgreSQLLogs"
  }
}

# ------------------------------------------------------------
# Key Vault diagnostic settings
# ------------------------------------------------------------

resource "azurerm_monitor_diagnostic_setting" "key_vault" {
  name                       = "diag-energycloud-keyvault"
  target_resource_id         = azurerm_key_vault.main.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  log_analytics_destination_type = "Dedicated"

  enabled_log {
    category = "AuditEvent"
  }
}