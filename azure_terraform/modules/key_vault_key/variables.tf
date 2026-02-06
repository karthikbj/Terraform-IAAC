variable "azurerm_key_vault_key" {
  description = "multiple azurerm_key_vault_key create"
  type = map(object({
    keyvaultname                     = string
    keyvaultresource_group_name      = string
    keyvaultkeyname                       = string
    keyvaultkey_type                      = string
    keyvaultkey_size                   = number
    keyvaultkey_opts                   = list(string)

  }))
}
