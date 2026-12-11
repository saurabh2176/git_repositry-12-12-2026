variable "NIC" {
  description = "Configuration for Azure Network Interfaces"

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    vnet_name           = string
    subnet_name         = string
    nsg_name            = string

    ip_configuration = object({
      name                          = string
      private_ip_address_allocation = string
    })
  }))
}

