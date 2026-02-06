
data "azurerm_storage_account" "this" {
  for_each = { for k, v in (var.azurerm_storage_container): v.name => v }
  name                              = each.value.storagename
  resource_group_name               = each.value.resource_group_name
}

resource "azurerm_storage_container" "example" {
  for_each = { for k, v in (var.azurerm_storage_container): v.name => v }
  name                  = each.value.name
  storage_account_name  = data.azurerm_storage_account.this[each.value.name].name
  container_access_type = each.value.container_access_type
}

