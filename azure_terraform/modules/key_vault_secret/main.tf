
data "azurerm_key_vault" "this" {
  for_each = { for k, v in (var.azurerm_key_vault_secret): v.secretname => v }
  name                = each.value.keyvaultname
  resource_group_name = each.value.keyvaultresource_group_name
}

resource "azurerm_key_vault_secret" "this" {
  for_each = { for k, v in (var.azurerm_key_vault_secret): v.secretname => v }
  name         = each.value.secretname
  value        = each.value.secretvalue
  key_vault_id = data.azurerm_key_vault.this["${each.value.secretname}"].id
}