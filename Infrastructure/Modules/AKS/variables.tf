variable "rg_name" { type = string }
variable "location" { type = string }
variable "cluster_name" {
  type = string
  default = "producify-cluster"
}

variable "aks_subnet_id" { type = string } # From VNet module
variable "node_count" {
  type    = number
  default = 2
}
variable "node_pool_vm_size" {
  type    = string
  default = "Standard_D2s_v3"
} 

variable "node_app_pool_vm_size" {
  type    = string
  default = "Standard_D2s_v3"
}
