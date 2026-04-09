variable "rg_name" {
  type    = string
  default = "productify"
}
variable "location" {
  type    = string
  description = "Azure region"
  default = "canadacentral"
}

variable "aks_subnet_name" {
  type    = string
  default = "aks_subnet"
}

variable "postgres_subnet_name" {
  type    = string
  default = "postgres_subnet"
}
