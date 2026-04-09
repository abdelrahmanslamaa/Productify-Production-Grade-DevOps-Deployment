data "azurerm_client_config" "current" {}
data "azuread_service_principal" "sp" {
  client_id = data.azurerm_client_config.current.client_id
}

resource "azurerm_postgresql_flexible_server" "db" {
  name                          = var.db_server_name
  resource_group_name           = var.rg_name
  location                      = var.location
  version                       = "16"
  delegated_subnet_id           = var.db_subnet_id
  private_dns_zone_id           = var.private_dns_zone_id
  sku_name                      = "B_Standard_B1ms"
  storage_mb                    = 32768
  public_network_access_enabled = false

  administrator_login    = var.db_username
  administrator_password = var.db_password

  depends_on = [var.vnet_dns_link_id]
  authentication {
    active_directory_auth_enabled = true
    password_auth_enabled         = true # Change this to true
    tenant_id                     = data.azurerm_client_config.current.tenant_id
  }

  lifecycle {
    prevent_destroy = false
    ignore_changes  = [zone]
  }
}

resource "azurerm_postgresql_flexible_server_active_directory_administrator" "db_admin" {
  server_name         = azurerm_postgresql_flexible_server.db.name
  resource_group_name = var.rg_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  object_id = data.azuread_service_principal.sp.object_id
  principal_name = data.azuread_service_principal.sp.display_name
  principal_type = "ServicePrincipal"
}

resource "azurerm_postgresql_flexible_server_database" "productify_db" {
  name      = "productify"
  server_id = azurerm_postgresql_flexible_server.db.id
  collation = "en_US.utf8"
  charset   = "utf8"
}
