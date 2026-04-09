variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "identity_name" {
  type    = string
  default = "productify-app-id"
}

variable "key_vault_id" {
  type        = string
  description = "The ID of the Key Vault for RBAC assignment"
}

variable "aks_oidc_issuer_url" {
  type        = string
  description = "The OIDC Issuer URL from the AKS cluster"
}

variable "k8s_namespace" {
  type    = string
  default = "production"
}

variable "k8s_service_account" {
  type    = string
  default = "productify-db-sa"
}

variable "db_id" {
    type        = string
  description = "Database ID"
}
