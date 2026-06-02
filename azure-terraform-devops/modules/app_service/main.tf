resource "azurerm_service_plan" "this" {
  name                = var.plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = var.os_type == "windows" ? "Windows" : "Linux"
  sku_name            = var.sku_name
  tags                = var.tags
}

resource "azurerm_linux_web_app" "linux" {
  count               = var.os_type == "linux" ? 1 : 0
  name                = var.web_app_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.this.id
  https_only          = true
  tags                = var.tags

  identity { type = "SystemAssigned" }

  site_config {
    always_on = false
    application_stack {
      docker_image_name   = var.container_image
      docker_registry_url = "https://${var.acr_login_server}"
    }
  }

  app_settings = {
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "false"
    DOCKER_REGISTRY_SERVER_URL          = "https://${var.acr_login_server}"
    STORAGE_ACCOUNT_NAME                = var.storage_account_name
  }
}

resource "azurerm_windows_web_app" "windows" {
  count               = var.os_type == "windows" ? 1 : 0
  name                = var.web_app_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.this.id
  https_only          = true
  tags                = var.tags

  identity { type = "SystemAssigned" }

  site_config {
    always_on = false
    application_stack {
      current_stack  = "dotnet"
      dotnet_version = "v8.0"
    }
  }

  app_settings = {
    STORAGE_ACCOUNT_NAME = var.storage_account_name
  }
}

resource "azurerm_role_assignment" "webapp_acr_pull" {
  count                = var.os_type == "linux" ? 1 : 0
  scope                = var.acr_id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_linux_web_app.linux[0].identity[0].principal_id
}
