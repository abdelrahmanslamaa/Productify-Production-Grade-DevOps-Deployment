output "db_password" {
  value     = module.Key_Vault.db_password
  sensitive = true
}

output "kv_name" {
  value = module.Key_Vault.kv_name
}

output "tenant_id" {
  value = module.Key_Vault.tenant_id
}

output "key_vault_uri" {
  value = module.Key_Vault.key_vault_uri
}


output "managed_identity_client_id" {
  value = module.Identity.managed_identity_client_id
  description = "Needed for the key vault in Secret Provider Class user Assigned Identity ID"
}

output "acr_name" {
  value = module.ACR.acr_name
}

output "acr_login_server" {
  value = module.ACR.acr_login_server
}

output "managed_identity_resource_id" {
  value       = module.Identity.managed_identity_resource_id # Or whatever your module output name is
  description = "Needed for the ServiceAccount annotation: azure.workload.identity/client-id"
}

output "k8s_service_account" {
  value = module.Identity.k8s_service_account
  description = "service account name from federated identity needed to create the same name in the cluster"
}

output "aks_name" {
  value = module.AKS.aks_name
}

output "rg_name" {
  value = azurerm_resource_group.rg_name_tf.name
}