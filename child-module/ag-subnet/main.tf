resource "azurerm_subnet" "snet1" {
  for_each             = var.snet
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes
}

data "azurerm_network_security_group" "nsg" {
  for_each = var.snet

  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_subnet_network_security_group_association" "snet_nsg" {
  for_each = var.snet

  subnet_id                 = azurerm_subnet.snet1[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg[each.key].id
}