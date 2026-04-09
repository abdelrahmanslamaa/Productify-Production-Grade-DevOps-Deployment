resource "azurerm_resource_group" "rg_name_tf" {
  location = var.location
  name     = var.rg_name
}

module "Vnet" {
  source = "./Modules/Vnet"

  location             = azurerm_resource_group.rg_name_tf.location
  rg_name              = azurerm_resource_group.rg_name_tf.name
  aks_subnet_name      = var.aks_subnet_name
  postgres_subnet_name = var.postgres_subnet_name
}

module "Key_Vault" {
  source        = "./Modules/Key_vault"
  aks_subnet_id = module.Vnet.aks_subnet_id
  location      = azurerm_resource_group.rg_name_tf.location
  rg_name       = azurerm_resource_group.rg_name_tf.name
  vnet_id       = module.Vnet.vnet_id
}

module "Postgres" {
  source               = "./Modules/PostgreSQL"
  db_subnet_id         = module.Vnet.db_subnet_id
  location             = azurerm_resource_group.rg_name_tf.location
  private_dns_zone_id  = module.Vnet.private_dns_zone_id
  rg_name              = azurerm_resource_group.rg_name_tf.name
  vnet_dns_link_id     = module.Vnet.postgres_dns_link_id
  db_password          = module.Key_Vault.db_password
  db_username          = "psqladmin"
}

module "Identity" {
  source              = "./Modules/Identity"
  rg_name             = azurerm_resource_group.rg_name_tf.name
  location            = azurerm_resource_group.rg_name_tf.location
  key_vault_id        = module.Key_Vault.key_vault_id
  aks_oidc_issuer_url = module.AKS.oidc_issuer_url
  db_id = module.Postgres.db_server_id
  depends_on = [module.AKS,module.Postgres,module.Key_Vault]
}

module "AKS" {
  source        = "./Modules/AKS"
  aks_subnet_id = module.Vnet.aks_subnet_id
  location      = azurerm_resource_group.rg_name_tf.location
  rg_name       = azurerm_resource_group.rg_name_tf.name
}

module "ACR" {
  source           = "./Modules/ACR"
  acr_location     = azurerm_resource_group.rg_name_tf.location
  rg_name          = azurerm_resource_group.rg_name_tf.name
  kubelet_identity_id = module.AKS.kubelet_identity_id
}
