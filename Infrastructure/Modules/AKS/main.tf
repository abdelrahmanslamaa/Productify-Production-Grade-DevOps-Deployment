data "azurerm_kubernetes_service_versions" "aks_version" {
  location        = var.location
  include_preview = false
}


resource "azurerm_kubernetes_cluster" "aks" {
  name                              = var.cluster_name
  location                          = var.location
  resource_group_name               = var.rg_name
  dns_prefix                        = var.cluster_name
  kubernetes_version                = data.azurerm_kubernetes_service_versions.aks_version.latest_version
  sku_tier                          = "Free"
  node_resource_group               = "${var.rg_name}-node-group"
  role_based_access_control_enabled = true
  oidc_issuer_enabled               = true
  workload_identity_enabled         = true

  key_vault_secrets_provider {
    secret_rotation_enabled = true
  }

  default_node_pool {
    name           = "systempool"
    vm_size        = var.node_pool_vm_size
    vnet_subnet_id = var.aks_subnet_id

    auto_scaling_enabled = true
    min_count            = 1
    max_count            = 2
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "app_pool" {
  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id
  name                  = "apppool"
  vm_size               = var.node_app_pool_vm_size
  vnet_subnet_id        = var.aks_subnet_id
  node_count            = 1
  node_labels = {
    workload = "applications"
  }
}
