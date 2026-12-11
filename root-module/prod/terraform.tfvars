rg = {
  rg1 = {
    name     = "rg-preprod"
    location = "indiasouthcentral"
  }
}

vnet1 = {
  vnet1 = {
    name                = "preprod-vnet"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    address_space       = ["10.0.0.0/16"]
  }
}

snet1 = {
  snet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-preprod"
    virtual_network_name = "preprod-vnet"
    address_prefixes     = ["10.0.1.0/24"]
    nsg_name             = "frontend-nsg"
  }

  snet2 = {
    name                 = "backend-subnet"
    resource_group_name  = "rg-preprod"
    virtual_network_name = "preprod-vnet"
    address_prefixes     = ["10.0.2.0/24"]
    nsg_name             = "backend-nsg"
  }

  snet3 = {
    name                 = "database-subnet"
    resource_group_name  = "rg-preprod"
    virtual_network_name = "preprod-vnet"
    address_prefixes     = ["10.0.3.0/24"]
    nsg_name             = "database-nsg"
  }
}


NSG1 = {

  frontend = {
    name                = "frontend-nsg"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"

    security_rules = [
      {
        name                       = "Allow-HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "Internet"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTPS"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "Internet"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-SSH-Trusted-IP"
        priority                   = 120
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "122.161.51.81/32"
        destination_address_prefix = "*"
      }
    ]
  }

  backend = {
    name                = "backend-nsg"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"

    security_rules = [
      {
        name                       = "Allow-Frontend"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "8080"
        source_address_prefix      = "10.0.1.0/24"
        destination_address_prefix = "*"
      }
    ]
  }

  database = {
    name                = "database-nsg"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"

    security_rules = [
      {
        name                       = "Allow-Backend"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "3306"
        source_address_prefix      = "10.0.2.0/24"
        destination_address_prefix = "*"
      }
    ]
  }
}

public_ip1 = {
  public_ip1 = {
    name                = "frontend-public-ip"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

NIC1 = {

  nic1 = {
    name                = "frontend-nic"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    vnet_name           = "preprod-vnet"
    subnet_name         = "frontend-subnet"
    nsg_name            = "frontend-nsg"

    ip_configuration = {
      name                          = "frontend-ipconfig"
      private_ip_address_allocation = "Dynamic"
    }
  }

  nic2 = {
    name                = "backend-nic"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    vnet_name           = "preprod-vnet"
    subnet_name         = "backend-subnet"
    nsg_name            = "backend-nsg"

    ip_configuration = {
      name                          = "backend-ipconfig"
      private_ip_address_allocation = "Dynamic"
    }
  }

  nic3 = {
    name                = "database-nic"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    vnet_name           = "preprod-vnet"
    subnet_name         = "database-subnet"
    nsg_name            = "database-nsg"

    ip_configuration = {
      name                          = "database-ipconfig"
      private_ip_address_allocation = "Dynamic"
    }
  }
}
vm_nic_data1 = {

  nic1 = {
    name                = "frontend-nic"
    resource_group_name = "rg-preprod"
  }

  nic2 = {
    name                = "backend-nic"
    resource_group_name = "rg-preprod"
  }

  nic3 = {
    name                = "database-nic"
    resource_group_name = "rg-preprod"
  }
}


vm1 = {
  nic1 = {
    name                = "frontend-vm"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    vm_size             = "Standard_B1s"

    os_disk = {
      name                 = "frontend-osdisk"
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
      disk_size_gb         = 30
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }
  }

  nic2 = {
    name                = "backend-vm"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    vm_size             = "Standard_B1s"

    os_disk = {
      name                 = "backend-osdisk"
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
      disk_size_gb         = 30
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }
  }

  nic3 = {
    name                = "database-vm"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    vm_size             = "Standard_B1s"

    os_disk = {
      name                 = "database-osdisk"
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
      disk_size_gb         = 30
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }
  }
}

LB1 = {
  lb1 = {
    name                = "preprod-lb"
    location            = "indiasouthcentral"
    resource_group_name = "rg-preprod"
    sku                 = "Standard"

    # Existing Public IP
    public_ip_name = "frontend-public-ip"

    # Existing Frontend NIC
    nic_name                  = "frontend-nic"
    nic_ip_configuration_name = "frontend-ipconfig"

    frontend_ip_configuration_name = "frontend-lb-ipconfig"

    backend_pool_name = "frontend-backend-pool"

    probe = {
      name     = "frontend-health-probe"
      protocol = "Tcp"
      port     = 80
    }

    rule = {
      name          = "frontend-http-rule"
      protocol      = "Tcp"
      frontend_port = 80
      backend_port  = 80
    }

    ssh_rule = {
      name          = "frontend-ssh-rule"
      probe_name    = "frontend-ssh-probe"
      protocol      = "Tcp"
      frontend_port = 22
      backend_port  = 22
    }
  }
}
