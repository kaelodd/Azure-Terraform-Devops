output "id" { value = azurerm_windows_virtual_machine.this.id }
output "private_ip" { value = azurerm_network_interface.this.private_ip_address }
output "public_ip" { value = azurerm_public_ip.this.ip_address }
