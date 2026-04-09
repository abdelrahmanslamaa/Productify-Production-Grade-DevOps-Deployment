output "kv_identity_id" {
  value       = azurerm_user_assigned_identity.kv_identity.id
  description = "Key vault identity"
}

output "kv_client_id" {
  value       = azurerm_user_assigned_identity.kv_identity.client_id
  description = "Key vault client id identity"
}

output "kv_principal_id" {
  value       = azurerm_user_assigned_identity.kv_identity.principal_id
  description = "Key vault principal id identity"
}

output "kv_identity_name" {
  value       = azurerm_user_assigned_identity.kv_identity.name
  description = "Key vault identity name id identity"
}

output "managed_identity_client_id" {
  value = azurerm_user_assigned_identity.kv_identity.client_id
}

output "managed_identity_resource_id" {
  value = azurerm_user_assigned_identity.kv_identity.id
}

output "k8s_service_account" {
  value = var.k8s_service_account
}