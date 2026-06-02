output "vm_id" { value = var.os_type == "linux" ? azurerm_linux_virtual_machine.linux[0].id : azurerm_windows_virtual_machine.windows[0].id }
output "public_ip" { value = azurerm_public_ip.this.ip_address }
