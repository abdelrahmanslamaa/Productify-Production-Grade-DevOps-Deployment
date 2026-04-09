resource "azurerm_container_registry" "acr" {
  location            = var.acr_location
  name                = var.container_registry_name
  resource_group_name = var.rg_name
  sku                 = "Standard"
  admin_enabled = false
}

resource "azurerm_role_assignment" "aks_acr_pull" {
  principal_id                     = var.kubelet_identity_id
  role_definition_name             = "AcrPull"
  scope                            = azurerm_container_registry.acr.id
  skip_service_principal_aad_check = true
}