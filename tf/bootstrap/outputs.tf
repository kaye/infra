output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "storage_account_name" {
  value = azurerm_storage_account.tfstate.name
}

output "container_name" {
  value = azurerm_storage_container.tfstate.name
}

output "keyvault_name" {
  value = azurerm_key_vault.this.name
}

output "keyvault_uri" {
  value = azurerm_key_vault.this.vault_uri
}
