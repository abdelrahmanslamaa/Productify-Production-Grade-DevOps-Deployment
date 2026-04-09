resource "azurerm_virtual_network" "vnet" {
  location            = var.location
  name                = var.productify_app_vnet_name
  resource_group_name = var.rg_name
  address_space       = var.address_space
}

resource "azurerm_subnet" "aks_subnet" {
  address_prefixes     = var.address_prefix_aks
  name                 = var.aks_subnet_name
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  depends_on           = [azurerm_virtual_network.vnet]
}

resource "azurerm_subnet" "postgres_subnet" {
  address_prefixes     = var.address_prefix_postgres_db
  name                 = var.postgres_subnet_name
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  delegation {
    name = "fs-delegation"
    service_delegation {
      name    = "Microsoft.DBforPostgreSQL/flexibleServers"
      actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
    }
  }
  depends_on = [azurerm_virtual_network.vnet]
}

resource "azurerm_private_dns_zone" "postgres_dns" {
  name                = "productify.postgres.database.azure.com"
  resource_group_name = var.rg_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "postgres_dns_link" {
  name                  = "postgres_dns_link"
  private_dns_zone_name = azurerm_private_dns_zone.postgres_dns.name
  resource_group_name   = var.rg_name
  virtual_network_id    = azurerm_virtual_network.vnet.id
  depends_on            = [azurerm_virtual_network.vnet]
}
