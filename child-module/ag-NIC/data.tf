# Fetch Existing Subnets

data "azurerm_subnet" "subnets" {
  for_each = var.NIC

  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
}


# Fetch Existing NSGs

data "azurerm_network_security_group" "nsg" {
  for_each = var.NIC

  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}
