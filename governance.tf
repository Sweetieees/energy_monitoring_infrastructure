# Audit resources missing the environment tag

resource "azurerm_policy_definition" "required_environment_tag" {
  name         = "energycloud-audit-environment-tag"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "EnergyCloud - Audit missing environment tag"
  description  = "Audits resources that do not have an environment tag."

  metadata = jsonencode({
    category = "Tags"
  })

  policy_rule = jsonencode({
    if = {
      field  = "tags['environment']"
      exists = "false"
    }
    then = {
      effect = "audit"
    }
  })
}

# Apply the policy to the EnergyCloud resource group

resource "azurerm_resource_group_policy_assignment" "required_environment_tag" {
  name                 = "audit-environment-tag"
  resource_group_id    = azurerm_resource_group.main.id
  policy_definition_id = azurerm_policy_definition.required_environment_tag.id

  display_name = "EnergyCloud - Environment tag compliance"
  description  = "Monitors resource tagging compliance within EnergyCloud."
  enforce      = true
}