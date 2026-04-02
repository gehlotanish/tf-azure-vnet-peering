data "azurerm_resource_group" "network_watcher_rg" {
  name = local.selected_bu_profile.flow_log.network_watcher_rg_name
}

