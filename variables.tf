variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "location" {
  description = "Azure region where the resources will be created"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
}

variable "dns_servers" {
  description = "List of DNS servers"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags to apply to the resources"
  type        = map(string)
  default     = {}
}

variable "subnets" {
  description = "Map of subnets to create (Mandatory)"
  type = map(object({
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))
}

variable "vnet_peerings" {
  description = "Map of VNet peerings with directional settings"
  type = map(object({
    remote_vnet_id              = string
    remote_virtual_network_name = string
    remote_resource_group_name  = string

    local_settings = optional(object({
      allow_virtual_network_access = optional(bool)
      allow_forwarded_traffic      = optional(bool)
      allow_gateway_transit        = optional(bool)
      use_remote_gateways          = optional(bool)
    }), {})

    remote_settings = optional(object({
      allow_virtual_network_access = optional(bool)
      allow_forwarded_traffic      = optional(bool)
      allow_gateway_transit        = optional(bool)
      use_remote_gateways          = optional(bool)
    }), {})
  }))
  default = {}
}

variable "shared_subscription_id" {
  description = "Subscription ID of the shared services subscription where Private DNS zones exist"
  type        = string
}

variable "private_dns_zone_names" {
  description = "List of Private DNS zone names to link to this VNet in the shared subscription"
  type        = list(string)
  default = [
    "privatelink.blob.core.windows.net",
    "privatelink.queue.core.windows.net",
    "privatelink.table.core.windows.net",
    "privatelink.file.core.windows.net",
    "privatelink.web.core.windows.net",
    "privatelink.dfs.core.windows.net",
    "privatelink.search.windows.net",
    "privatelink.vaultcore.azure.net",
    "privatelink.managedhsm.azure.net",
    "privatelink.servicebus.windows.net",
    "privatelink.eventgrid.azure.net",
    "privatelink.eventhub.windows.net",
    "privatelink.azurewebsites.net",
    "privatelink.scm.azurewebsites.net",
    "privatelink.database.windows.net",
    "privatelink.sql.azuresynapse.net",
    "privatelink.sql.database.azure.com",
  ]
}

variable "shared_private_dns_resource_group_name" {
  description = "Resource group name where the shared Private DNS zones are located"
  type        = string
}

variable "private_dns_registration_enabled" {
  description = "Whether auto-registration is enabled for the VNet link"
  type        = bool
  default     = false
}

variable "business_unit" {
  description = "Business unit used to select hardcoded network profile (agency or transit)."
  type        = string
  validation {
    condition     = contains(["agency", "transit"], var.business_unit)
    error_message = "business_unit must be either 'agency' or 'transit'."
  }
}
