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