output "vnet_id" { value = azurerm_virtual_network.this.id }
output "vm_subnet_id" { value = azurerm_subnet.vm.id }
output "aks_subnet_id" { value = azurerm_subnet.aks.id }
