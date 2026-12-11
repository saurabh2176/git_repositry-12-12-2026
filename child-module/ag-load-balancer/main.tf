resource "azurerm_lb" "lb" {
  for_each = var.LB

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = each.value.sku

  frontend_ip_configuration {
    name = each.value.frontend_ip_configuration_name

    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}

resource "azurerm_lb_backend_address_pool" "backend_pool" {
  for_each = var.LB

  name            = each.value.backend_pool_name
  loadbalancer_id = azurerm_lb.lb[each.key].id
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_pool" {
  for_each = var.LB

  network_interface_id = data.azurerm_network_interface.nic[each.key].id

  ip_configuration_name = each.value.nic_ip_configuration_name

  backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pool[each.key].id
}

resource "azurerm_lb_probe" "probe" {
  for_each = var.LB

  name            = each.value.probe.name
  loadbalancer_id = azurerm_lb.lb[each.key].id
  protocol        = each.value.probe.protocol
  port            = each.value.probe.port
}

resource "azurerm_lb_rule" "rule" {
  for_each = var.LB

  name            = each.value.rule.name
  loadbalancer_id = azurerm_lb.lb[each.key].id

  protocol      = each.value.rule.protocol
  frontend_port = each.value.rule.frontend_port
  backend_port  = each.value.rule.backend_port

  frontend_ip_configuration_name = each.value.frontend_ip_configuration_name

  backend_address_pool_ids = [
    azurerm_lb_backend_address_pool.backend_pool[each.key].id
  ]

  probe_id = azurerm_lb_probe.probe[each.key].id
}

resource "azurerm_lb_probe" "ssh" {
  for_each = var.LB

  name            = each.value.ssh_rule.probe_name
  loadbalancer_id = azurerm_lb.lb[each.key].id
  protocol        = each.value.ssh_rule.protocol
  port            = each.value.ssh_rule.backend_port
}

resource "azurerm_lb_rule" "ssh" {
  for_each = var.LB

  name            = each.value.ssh_rule.name
  loadbalancer_id = azurerm_lb.lb[each.key].id

  protocol      = each.value.ssh_rule.protocol
  frontend_port = each.value.ssh_rule.frontend_port
  backend_port  = each.value.ssh_rule.backend_port

  frontend_ip_configuration_name = each.value.frontend_ip_configuration_name

  backend_address_pool_ids = [
    azurerm_lb_backend_address_pool.backend_pool[each.key].id
  ]

  probe_id = azurerm_lb_probe.ssh[each.key].id
}