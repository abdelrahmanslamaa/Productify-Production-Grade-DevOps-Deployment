output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "aks_subnet_id" {
  value = azurerm_subnet.aks_subnet.id
  description = "Pass this to the AKS module"
}

output "db_subnet_id" {
  value = azurerm_subnet.postgres_subnet.id
  description = "Pass this to the PostgreSQL module"
}

output "private_dns_zone_id" {
  value = azurerm_private_dns_zone.postgres_dns.id
  description = "Postgres needs this to link to the VNet"
}

output "postgres_dns_link_id" {
  value = azurerm_private_dns_zone_virtual_network_link.postgres_dns_link.id
}