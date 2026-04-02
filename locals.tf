locals {
  # BU-specific network profile. Keep IDs centralized in the module so callers only pass `business_unit`.
  bu_network_profile = {
    agency = {
      virtual_hub_connections = {
        primary = "/subscriptions/0d67a6e0-4e87-4b09-b1c6-ecceb08b6193/resourceGroups/rg-agency-network-prod-01/providers/Microsoft.Network/virtualHubs/vhub-agency-prod-wus2-01"
      }
      flow_log = {
        network_watcher_name         = "NetworkWatcher_westus2"
        network_watcher_rg_name      = "NetworkWatcherRG"
        storage_account_id           = "/subscriptions/0d67a6e0-4e87-4b09-b1c6-ecceb08b6193/resourceGroups/rg-agency-infosec-sharedresources-prod-01/providers/Microsoft.Storage/storageAccounts/stagencyvnetlogprodwus2"
        workspace_id                 = "c6d6b5aa-a22e-4fb8-bbf8-7d351f7df2a5"
        workspace_region             = "westus2"
        workspace_resource_id        = "/subscriptions/0d67a6e0-4e87-4b09-b1c6-ecceb08b6193/resourceGroups/rg-agency-infosec-sharedresources-prod-01/providers/Microsoft.OperationalInsights/workspaces/law-agency-infosec-shared-prod-wus2-01"
        retention_days               = 1
        traffic_analytics_interval_m = 10
      }
    }
    transit = {
      virtual_hub_connections = {
        primary = "/subscriptions/0d67a6e0-4e87-4b09-b1c6-ecceb08b6193/resourceGroups/rg-transit-network-prod-01/providers/Microsoft.Network/virtualHubs/vhub-transit-prod-wus2-01"
      }
      flow_log = {
        network_watcher_name         = "NetworkWatcher_westus2"
        network_watcher_rg_name      = "NetworkWatcherRG"
        storage_account_id           = "/subscriptions/0d67a6e0-4e87-4b09-b1c6-ecceb08b6193/resourceGroups/rg-transit-infosec-sharedresources-prod-01/providers/Microsoft.Storage/storageAccounts/sttransitvnetlogprodwus2"
        workspace_id                 = "5595764c-c994-4345-b282-c134e2a05e58"
        workspace_region             = "westus2"
        workspace_resource_id        = "/subscriptions/0d67a6e0-4e87-4b09-b1c6-ecceb08b6193/resourceGroups/rg-transit-infosec-sharedresources-prod-01/providers/Microsoft.OperationalInsights/workspaces/law-transit-infosec-shared-prod-wus2-01"
        retention_days               = 1
        traffic_analytics_interval_m = 10
      }
    }
  }

  selected_bu_profile = local.bu_network_profile[var.business_unit]
}
