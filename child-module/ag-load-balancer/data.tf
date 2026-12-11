data "azurerm_public_ip" "pip" {
  for_each = var.LB

  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_network_interface" "nic" {
  for_each = var.LB

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}