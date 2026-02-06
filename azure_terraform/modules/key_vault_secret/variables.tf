variable "azurerm_key_vault_secret" {
  description = "multiple azurerm_key_vault_secret create"
  type = map(object({
    keyvaultname                     = string
    keyvaultresource_group_name      = string
    secretname                       = string
    secretvalue                      = string
  }))
}

