
data "azurerm_key_vault" "this" {
  for_each = { for k, v in (var.azurerm_key_vault_key): v.keyvaultkeyname => v }
  name                = each.value.keyvaultname
  resource_group_name = each.value.keyvaultresource_group_name
}

resource "azurerm_key_vault_key" "this" {
  for_each = { for k, v in (var.azurerm_key_vault_key): v.keyvaultkeyname => v }
  name         = each.value.keyvaultkeyname
  key_vault_id = data.azurerm_key_vault.this["${each.value.keyvaultkeyname}"].id
  key_type     = each.value.keyvaultkey_type
  key_size     = each.value.keyvaultkey_size
  key_opts     = each.value.keyvaultkey_opts  
}

