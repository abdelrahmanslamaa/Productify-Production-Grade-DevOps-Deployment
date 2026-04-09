variable "rg_name" { type = string }
variable "location" { type = string }
variable "db_server_name" {
  type = string
  default = "prodctifydb"
}
variable "db_subnet_id" { type = string }
variable "private_dns_zone_id" { type = string }

variable "vnet_dns_link_id" {
  type        = string
  description = "Ensures the DNS link is ready before DB creation"
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type = string
}
