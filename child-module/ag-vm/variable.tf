
variable "VM" {
  description = "Linux VM configuration"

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

variable "admin_username" {
  description = "Linux VM administrator username from Key Vault"
  type        = string
  sensitive   = true
}

variable "admin_password" {
  description = "Linux VM administrator password from Key Vault"
  type        = string
  sensitive   = true
}

variable "nic_ids" {
  description = "Network interface IDs"
  type        = map(string)
}
