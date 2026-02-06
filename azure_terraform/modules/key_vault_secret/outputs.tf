output "obj" {
  value = azurerm_key_vault_secret.this 
  depends_on = [azurerm_key_vault_secret.this]
}
