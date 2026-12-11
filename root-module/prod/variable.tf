
variable "rg" {}

variable "vnet1" {}

variable "snet1" {}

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
}

variable "public_ip1" {}

variable "NIC1" {
  description = "NIC configuration for Preprod environment"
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

variable "vm_nic_data1" {
  description = "Existing NIC configuration"

  type = map(object({
    name                = string
    resource_group_name = string
  }))
}

variable "LB1" {
  description = "Load Balancer Configuration"
}
