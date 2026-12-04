# ==========================================
# Private Endpoint Subnet
# ==========================================

resource "azurerm_subnet" "private_endpoints" {
  name                 = "snet-private-endpoints"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.private_endpoint_subnet_prefix]

  private_endpoint_network_policies = "Disabled"
}

# ==========================================
# PostgreSQL Private Link DNS Zone
# ==========================================

resource "azurerm_private_dns_zone" "postgres_private_link" {
  name                = "privatelink.postgres.database.azure.com"
  resource_group_name = azurerm_resource_group.main.name

  tags = local.common_tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "postgres_private_link" {
  name                  = "postgres-private-link-vnet-link"
  resource_group_name   = azurerm_resource_group.main.name
  private_dns_zone_name = azurerm_private_dns_zone.postgres_private_link.name
  virtual_network_id    = azurerm_virtual_network.main.id

  registration_enabled = false

  tags = local.common_tags
}

# ==========================================
# PostgreSQL Private Endpoint
# ==========================================

resource "azurerm_private_endpoint" "postgres" {
  name                = "pe-${local.name_prefix}-postgres"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  subnet_id           = azurerm_subnet.private_endpoints.id

  private_service_connection {
    name                           = "psc-${local.name_prefix}-postgres"
    private_connection_resource_id = data.azurerm_postgresql_flexible_server.existing.id
    subresource_names              = ["postgresqlServer"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name = "postgres-private-dns-group"

    private_dns_zone_ids = [
      azurerm_private_dns_zone.postgres_private_link.id
    ]
  }

  tags = local.common_tags
}