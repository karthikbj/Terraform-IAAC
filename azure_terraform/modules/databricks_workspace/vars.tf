
variable "azurerm_databricks_workspace_map" {
  description = "azurerm_databricks_workspace_map"
  type = map(object({
    resource_group_name        = string
    name                       = string
    tags                       = map(string)
    sku                        = string
    location                   =string
  }))
}

