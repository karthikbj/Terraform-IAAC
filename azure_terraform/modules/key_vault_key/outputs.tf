output "obj" {
  value = azurerm_key_vault_key.this 
  depends_on = [azurerm_key_vault_key.this]
}
