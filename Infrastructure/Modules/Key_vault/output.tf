output "key_vault_id" {
  value = azurerm_key_vault.kv.id
  description = "Needed for the Role Assignment in the Identity module"
}

output "key_vault_uri" {
  value = azurerm_key_vault.kv.vault_uri
  description = "app needs this URL to know where to ask for secrets"
}

output "kv_dns_zone_id" {
  value = azurerm_private_dns_zone.kv_dns.id
  # Useful if need to link other VNets to this same DNS zone later.
}

output "kv_name" {
  value = azurerm_key_vault.kv.name
}

output "tenant_id" {
  value = data.azurerm_client_config.current.tenant_id
}

output "db_password" {
  value = azurerm_key_vault_secret.db_password.value
  sensitive = true
}