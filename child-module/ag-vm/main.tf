resource "azurerm_linux_virtual_machine" "vms" {
#checkov:skip=CKV_AZURE_1:Password authentication is intentionally enabled for this learning pipeline.
#checkov:skip=CKV_AZURE_178:SSH key authentication will be implemented in a separate pipeline.
#checkov:skip=CKV_AZURE_149:Password authentication is intentionally enabled for this environment.

  for_each              = var.VM
  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  size                  = each.value.vm_size

  network_interface_ids = [var.nic_ids[each.key]]

  admin_username = var.admin_username
  admin_password = var.admin_password

  disable_password_authentication = false
  allow_extension_operations      = false

  dynamic "os_disk" {
    for_each = [each.value.os_disk]

    content {
      name                 = os_disk.value.name
      caching              = os_disk.value.caching
      storage_account_type = os_disk.value.storage_account_type
      disk_size_gb         = os_disk.value.disk_size_gb
    }
  }

  dynamic "source_image_reference" {
    for_each = [each.value.source_image_reference]

    content {
      publisher = source_image_reference.value.publisher
      offer     = source_image_reference.value.offer
      sku       = source_image_reference.value.sku
      version   = source_image_reference.value.version
    }
  }
}