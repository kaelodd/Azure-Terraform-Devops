output "web_app_id" { value = var.os_type == "linux" ? azurerm_linux_web_app.linux[0].id : azurerm_windows_web_app.windows[0].id }
output "default_hostname" { value = var.os_type == "linux" ? azurerm_linux_web_app.linux[0].default_hostname : azurerm_windows_web_app.windows[0].default_hostname }
