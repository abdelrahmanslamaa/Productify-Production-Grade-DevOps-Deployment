variable "rg_name" {
  type        = string
  description = "Name of the existing resource group"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "key_vault_name" {
  type        = string
  description = "key vault name"
  default     = "producifyappkv93932"
}

variable "aks_subnet_id" {
  type        = string
  description = "AKS subnet id"
}

variable "vnet_id" {
  description = "Main vnet ID"
}
