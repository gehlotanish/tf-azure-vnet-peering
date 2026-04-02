#
resource "time_static" "current" {}

resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_address_space
  dns_servers         = var.dns_servers

  tags = merge(
    {
      CreateDate = "${time_static.current.year}/${time_static.current.month}/${time_static.current.day}"
    },
    var.tags
  )
}

resource "azurerm_subnet" "subnets" {
  for_each             = var.subnets
  name                 = each.key
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = each.value.address_prefixes
  service_endpoints    = lookup(each.value, "service_endpoints", [])
}



resource "azurerm_virtual_network_peering" "local_to_remote" {
  for_each = var.vnet_peerings

  name                      = "${each.key}-${each.value.remote_virtual_network_name}"
  resource_group_name       = var.resource_group_name
  virtual_network_name      = azurerm_virtual_network.vnet.name
  remote_virtual_network_id = each.value.remote_vnet_id

  allow_virtual_network_access = lookup(each.value.local_settings, "allow_virtual_network_access", true)
  allow_forwarded_traffic      = lookup(each.value.local_settings, "allow_forwarded_traffic", false)
  allow_gateway_transit        = lookup(each.value.local_settings, "allow_gateway_transit", false)
  use_remote_gateways          = lookup(each.value.local_settings, "use_remote_gateways", false)
}

resource "azurerm_virtual_network_peering" "remote_to_local" {
  for_each = var.vnet_peerings

  name                      = "${each.key}-${azurerm_virtual_network.vnet.name}"
  resource_group_name       = each.value.remote_resource_group_name
  virtual_network_name      = each.value.remote_virtual_network_name
  remote_virtual_network_id = azurerm_virtual_network.vnet.id

  allow_virtual_network_access = lookup(each.value.remote_settings, "allow_virtual_network_access", true)
  allow_forwarded_traffic      = lookup(each.value.remote_settings, "allow_forwarded_traffic", false)
  allow_gateway_transit        = lookup(each.value.remote_settings, "allow_gateway_transit", false)
  use_remote_gateways          = lookup(each.value.remote_settings, "use_remote_gateways", false)
}

resource "azurerm_virtual_hub_connection" "vhub_connections" {
  for_each = local.selected_bu_profile.virtual_hub_connections

  name                      = "${azurerm_virtual_network.vnet.name}-${each.key}"
  virtual_hub_id            = each.value
  remote_virtual_network_id = azurerm_virtual_network.vnet.id
}

resource "azurerm_private_dns_zone_virtual_network_link" "shared_links" {
  provider = azurerm.shared
  for_each = toset(var.private_dns_zone_names)

  name                  = "${azurerm_virtual_network.vnet.name}-link-${each.value}"
  resource_group_name   = var.shared_private_dns_resource_group_name
  private_dns_zone_name = each.value
  virtual_network_id    = azurerm_virtual_network.vnet.id

  registration_enabled = var.private_dns_registration_enabled

  tags = var.tags
}

resource "azurerm_network_watcher" "eams_prod" {
  name                = local.selected_bu_profile.flow_log.network_watcher_name
  location            = data.azurerm_resource_group.network_watcher_rg.location
  resource_group_name = data.azurerm_resource_group.network_watcher_rg.name
  tags                = var.tags
}

resource "azurerm_network_watcher_flow_log" "vnet_flow_log" {
  network_watcher_name = azurerm_network_watcher.eams_prod.name
  resource_group_name  = data.azurerm_resource_group.network_watcher_rg.name
  name                 = "vnet-flowlogs-${var.business_unit}-${azurerm_virtual_network.vnet.name}"

  target_resource_id = azurerm_virtual_network.vnet.id
  storage_account_id = local.selected_bu_profile.flow_log.storage_account_id
  enabled            = true

  retention_policy {
    enabled = true
    days    = local.selected_bu_profile.flow_log.retention_days
  }

  traffic_analytics {
    enabled               = true
    workspace_id          = local.selected_bu_profile.flow_log.workspace_id
    workspace_region      = local.selected_bu_profile.flow_log.workspace_region
    workspace_resource_id = local.selected_bu_profile.flow_log.workspace_resource_id
    interval_in_minutes   = local.selected_bu_profile.flow_log.traffic_analytics_interval_m
  }

  tags = var.tags
}

