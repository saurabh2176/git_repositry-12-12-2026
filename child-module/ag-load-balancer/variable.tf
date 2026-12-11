variable "LB" {
  description = "Load Balancer Configuration"

  type = map(object({
    name                           = string
    location                       = string
    resource_group_name            = string
    sku                            = string
    public_ip_name                 = string
    nic_name                       = string
    nic_ip_configuration_name      = string
    frontend_ip_configuration_name = string
    backend_pool_name              = string

    probe = object({
      name     = string
      protocol = string
      port     = number
    })

    rule = object({
      name          = string
      protocol      = string
      frontend_port = number
      backend_port  = number
    })

    ssh_rule = object({
      name          = string
      probe_name    = string
      protocol      = string
      frontend_port = number
      backend_port  = number
    })
  }))
}