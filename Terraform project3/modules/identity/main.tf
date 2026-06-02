resource "azuread_application" "this" {
  display_name = var.application_name
}

resource "azuread_service_principal" "this" {
  client_id = azuread_application.this.client_id
}

resource "azurerm_role_assignment" "rg_contributor" {
  scope                = var.resource_group_scope_id
  role_definition_name = "Contributor"
  principal_id         = azuread_service_principal.this.object_id
}
