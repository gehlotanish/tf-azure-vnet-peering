vnet_name           = "my-vnet"
location            = "eastus"
resource_group_name = "my-resource-group"
vnet_address_space  = ["10.0.0.0/16"]
dns_servers         = ["8.8.8.8", "8.8.4.4"]

tags = {
  Environment = "Production"
  Owner       = "Team-Infra"
}

subnets = {
  subnet1 = {
    address_prefixes  = ["10.0.1.0/24"]
    service_endpoints = ["Microsoft.Storage"]
  }
  subnet2 = {
    address_prefixes = ["10.0.2.0/24"]
  }
}

# Optionally add peerings. To skip peerings, simply leave it as an empty map.
vnet_peerings = {
  # Example peering:
  # peer1 = {
  #   remote_vnet_id              = "/subscriptions/12345678/resourceGroups/peer-rg/providers/Microsoft.Network/virtualNetworks/remote-vnet"
  #   remote_virtual_network_name = "remote-vnet"
  #   remote_resource_group_name  = "peer-rg"
  #   local_settings = {
  #     allow_virtual_network_access = true
  #     allow_forwarded_traffic      = false
  #     allow_gateway_transit        = false
  #     use_remote_gateways          = false
  #   }
  #   remote_settings = {
  #     allow_virtual_network_access = true
  #     allow_forwarded_traffic      = false
  #     allow_gateway_transit        = false
  #     use_remote_gateways          = false
  #   }
  # }
}

# Virtual Hub connections - connect VNet to existing Virtual Hubs
virtual_hub_connections = {
  # main_hub = "/subscriptions/12345678-1234-1234-1234-123456789012/resourceGroups/hub-rg/providers/Microsoft.Network/virtualHubs/main-hub"
}

# Shared subscription settings for Private DNS zones
shared_subscription_id                 = "12345678-1234-1234-1234-123456789012"
shared_private_dns_resource_group_name = "shared-dns-rg"

# Private DNS registration (optional, defaults to false)
private_dns_registration_enabled = false

