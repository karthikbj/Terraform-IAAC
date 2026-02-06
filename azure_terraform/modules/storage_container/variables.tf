variable "azurerm_storage_container" {
  description = "multiple azurerm_storage_account create"
  type = map(object({
    resource_group_name        = string
    name                       = string
    storagename                = string
    container_access_type      = string
  }))
}
