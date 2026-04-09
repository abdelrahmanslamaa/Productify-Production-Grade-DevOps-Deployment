output "db_server_fqdn" {
  value       = azurerm_postgresql_flexible_server.db.fqdn
  description = "The fully qualified domain name of the PostgreSQL server"
}

output "db_server_id" {
  value       = azurerm_postgresql_flexible_server.db.id
  description = "The ID of the PostgreSQL Flexible Server"
}

output "db_server_name" {
  value       = azurerm_postgresql_flexible_server.db.name
  description = "The name of the PostgreSQL Flexible Server"
}