output "resource_group_name" { value = module.rg.name }
output "acr_login_server" { value = module.acr.login_server }
output "web_app_url" { value = "https://${module.app_service.default_hostname}" }
output "static_web_app_host" { value = module.static_web_app.default_host_name }
output "vm_public_ip" { value = module.vm.public_ip }
output "aks_name" { value = module.aks.name }
output "service_principal_client_id" { value = module.service_principal.client_id }
output "service_principal_client_secret" { value = module.service_principal.client_secret sensitive = true }
