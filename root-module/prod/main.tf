
module "resource_group" {
  source         = "../../child-module/ag-resource"
  resource_group = var.rg
}

module "virtual_network" {
  source     = "../../child-module/ag-vnet"
  vnet       = var.vnet1
  depends_on = [module.resource_group]
}

module "subnet" {
  source     = "../../child-module/ag-subnet"
  snet       = var.snet1
  depends_on = [module.virtual_network, module.network_security_group]
}

module "network_security_group" {
  source     = "../../child-module/ag-NSG"
  NSG        = var.NSG1
  depends_on = [module.resource_group]
}

module "public_ip" {
  source     = "../../child-module/ag-public-IP"
  PIP        = var.public_ip1
  depends_on = [module.network_security_group]
}

module "network_interface" {
  source     = "../../child-module/ag-NIC"
  NIC        = var.NIC1
  depends_on = [module.subnet, module.network_security_group]
}

module "virtual_machine" {
  source = "../../child-module/ag-vm"

  VM      = var.vm1
  nic_ids = module.network_interface.nic_ids

  admin_username = var.admin_username
  admin_password = var.admin_password
}

module "load_balancer" {
  source     = "../../child-module/ag-load-balancer"
  LB         = var.LB1
  depends_on = [module.public_ip, module.network_interface]
}
