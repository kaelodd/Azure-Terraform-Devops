output "client_id" { value = azuread_application.this.client_id }
output "tenant_scoped_object_id" { value = azuread_service_principal.this.object_id }
output "client_secret" { value = azuread_service_principal_password.this.value sensitive = true }
