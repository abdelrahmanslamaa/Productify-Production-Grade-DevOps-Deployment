data "azurerm_client_config" "current" {}
data "azuread_service_principal" "sp" {
  client_id = data.azurerm_client_config.current.client_id
}

resource "azurerm_user_assigned_identity" "kv_identity" {
  location            = var.location
  name                = var.identity_name
  resource_group_name = var.rg_name
}

resource "azurerm_role_assignment" "kv_role" {
  principal_id         = azurerm_user_assigned_identity.kv_identity.principal_id
  scope                = var.key_vault_id
  role_definition_name = "Key Vault Secrets User"
}

resource "azurerm_role_assignment" "postgres_access" {
  scope                = var.db_id
  role_definition_name = "Reader"
  principal_id         = azurerm_user_assigned_identity.kv_identity.principal_id
}

resource "azurerm_role_assignment" "postgres_aad_user" {
  scope                = var.db_id
  role_definition_name = "Monitoring Metrics Publisher"
  principal_id         = azurerm_user_assigned_identity.kv_identity.principal_id
}

resource "azurerm_federated_identity_credential" "aks_federation" {
  audience            = ["api://AzureADTokenExchange"]
  issuer              = var.aks_oidc_issuer_url
  name                = "${var.identity_name}-federation"
  parent_id           = azurerm_user_assigned_identity.kv_identity.id
  resource_group_name = var.rg_name
  subject             = "system:serviceaccount:${var.k8s_namespace}:${var.k8s_service_account}"
}

