
resource "azurerm_databricks_workspace" "this" {
  for_each = { for k, v in (var.azurerm_databricks_workspace_map): v.name => v }
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = each.value.sku
  tags                = each.value.tags
}
output azurerm_databricks_workspace {
  value       = azurerm_databricks_workspace.this["izdlproddatabricks"].id
}

