variable "rg" {
  type = any
}

variable "vnet1" {
  type = any
}

variable "snet1" {
  type = any
}

# VM credentials retrieved from Azure Key Vault through GitHub Actions
variable "admin_username" {
  description = "Linux VM administrator username from Azure Key Vault"
  type        = string
  sensitive   = true
}

variable "admin_password" {
  description = "Linux VM administrator password from Azure Key Vault"
  type        = string
  sensitive   = true
}

variable "NSG1" {
  description = "NSG configuration for Preprod environment"
  type        = any
}

variable "public_ip1" {
  type = any
}

variable "NIC1" {
  description = "NIC configuration for Preprod environment"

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

variable "vm1" {
  description = "Configuration for Linux Virtual Machines"

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    vm_size             = string

    os_disk = object({
      name                 = string
      caching              = string
      storage_account_type = string
      disk_size_gb         = number
    })

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
  }))
}


variable "LB1" {
  description = "Load Balancer Configuration"
  type        = any
}