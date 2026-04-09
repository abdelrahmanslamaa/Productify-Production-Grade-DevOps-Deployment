variable "rg_name" {
  type = string
  description = "Name of the existing resource group"
}

variable "location" {
  type = string
  description = "Azure region"
}

variable "aks_subnet_name" {
  type = string
}

variable "postgres_subnet_name" {
  type = string
}

variable "productify_app_vnet_name" {
  type    = string
  default = "productify_app_vnet"
}

variable "address_space" {
  type    = list(string)
  default = ["10.1.0.0/16"]
}

variable "address_prefix_aks" {
  type    = list(string)
  default = ["10.1.1.0/24"]
}

variable "address_prefix_postgres_db" {
  type    = list(string)
  default = ["10.1.2.0/24"]
}
