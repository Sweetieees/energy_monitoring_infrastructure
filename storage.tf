# ==========================================
# Unique resource suffix
# ==========================================

locals {
  resource_suffix = substr(
    replace(data.azurerm_client_config.current.subscription_id, "-", ""),
    0,
    10
  )
}

# ==========================================
# Azure Storage Account
# ==========================================

resource "azurerm_storage_account" "reports" {
  name                     = "stenergy${local.resource_suffix}"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = var.storage_replication_type
  account_kind             = "StorageV2"
  access_tier              = "Hot"

  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false
  default_to_oauth_authentication = true

  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 7
    }

    container_delete_retention_policy {
      days = 7
    }
  }

  tags = local.common_tags
}

# ==========================================
# Private Reports Container
# ==========================================

resource "azurerm_storage_container" "reports" {
  name                  = "reports"
  storage_account_id    = azurerm_storage_account.reports.id
  container_access_type = "private"
}

# ==========================================
# Storage Lifecycle Management
# ==========================================

resource "azurerm_storage_management_policy" "reports" {
  storage_account_id = azurerm_storage_account.reports.id

  rule {
    name    = "archive-old-reports"
    enabled = true

    filters {
      prefix_match = ["reports/"]
      blob_types   = ["blockBlob"]
    }

    actions {
      base_blob {
        tier_to_cool_after_days_since_modification_greater_than = 30
        delete_after_days_since_modification_greater_than       = 365
      }
    }
  }
}
# ==========================================
# Existing PostgreSQL Flexible Server
# ==========================================

data "azurerm_postgresql_flexible_server" "existing" {
  name                = var.existing_postgres_server_name
  resource_group_name = var.existing_postgres_resource_group
}