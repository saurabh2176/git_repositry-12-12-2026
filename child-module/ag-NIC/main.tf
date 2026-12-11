# Create Network Interfaces

resource "azurerm_network_interface" "nic" {
  for_each = var.NIC

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name = each.value.ip_configuration.name

    subnet_id = data.azurerm_subnet.subnets[each.key].id

    private_ip_address_allocation = each.value.ip_configuration.private_ip_address_allocation
  }
}


# Associate NSG with NIC

resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  for_each = var.NIC

  network_interface_id = azurerm_network_interface.nic[each.key].id

  network_security_group_id = data.azurerm_network_security_group.nsg[each.key].id
}