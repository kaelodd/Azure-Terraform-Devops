terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "azuread" {}

data "azurerm_client_config" "current" {}

module "resource_group" {
  source   = "../../modules/resource-group"
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "networking" {
  source              = "../../modules/networking"
  name                = var.vnet_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  address_space       = var.vnet_address_space
  subnets             = var.subnets
  tags                = var.tags
}

module "identity" {
  source                  = "../../modules/identity"
  application_name        = var.service_principal_name
  resource_group_scope_id = module.resource_group.id
}

module "monitoring" {
  source                  = "../../modules/monitoring"
  resource_group_name     = module.resource_group.name
  location                = module.resource_group.location
  log_analytics_name      = var.log_analytics_name
  app_insights_name       = var.app_insights_name
  tags                    = var.tags
}

module "storage" {
  source              = "../../modules/storage"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  storage_accounts    = var.storage_accounts
  tags                = var.tags
}

module "keyvault" {
  source              = "../../modules/keyvault"
  name                = var.key_vault_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tenant_id           = data.azurerm_client_config.current.tenant_id
  object_id           = data.azurerm_client_config.current.object_id
  secrets             = var.key_vault_secrets
  tags                = var.tags
}

module "acr" {
  source              = "../../modules/acr"
  name                = var.acr_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  sku                 = var.acr_sku
  admin_enabled       = false
  tags                = var.tags
}

module "aks" {
  source                     = "../../modules/aks"
  name                       = var.aks_name
  resource_group_name        = module.resource_group.name
  location                   = module.resource_group.location
  dns_prefix                 = var.aks_dns_prefix
  subnet_id                  = module.networking.subnet_ids["snet-aks"]
  acr_id                     = module.acr.id
  log_analytics_workspace_id = module.monitoring.log_analytics_workspace_id
  node_count                 = var.aks_node_count
  node_vm_size               = var.aks_node_vm_size
  tags                       = var.tags
}

module "linux_vm" {
  source              = "../../modules/linux-vm"
  name                = var.linux_vm_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.networking.subnet_ids["snet-linux-vm"]
  admin_username      = var.linux_admin_username
  ssh_public_key      = var.linux_ssh_public_key
  vm_size             = var.linux_vm_size
  tags                = var.tags
}

module "windows_vm" {
  source              = "../../modules/windows-vm"
  name                = var.windows_vm_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.networking.subnet_ids["snet-windows-vm"]
  admin_username      = var.windows_admin_username
  admin_password      = var.windows_admin_password
  vm_size             = var.windows_vm_size
  tags                = var.tags
}

module "linux_webapp" {
  source              = "../../modules/linux-webapp"
  plan_name           = var.linux_webapp_plan_name
  app_name            = var.linux_webapp_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  sku_name            = var.webapp_sku_name
  docker_image_name   = var.linux_webapp_docker_image
  docker_registry_url = "https://${module.acr.login_server}"
  app_settings = merge(var.common_app_settings, {
    APPLICATIONINSIGHTS_CONNECTION_STRING = module.monitoring.application_insights_connection_string
    STORAGE_ACCOUNT_NAME                  = module.storage.storage_account_names["appdata"]
    KEY_VAULT_URI                         = module.keyvault.vault_uri
  })
  tags = var.tags
}

module "windows_webapp" {
  source              = "../../modules/windows-webapp"
  plan_name           = var.windows_webapp_plan_name
  app_name            = var.windows_webapp_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  sku_name            = var.webapp_sku_name
  dotnet_version      = var.windows_webapp_dotnet_version
  app_settings = merge(var.common_app_settings, {
    APPLICATIONINSIGHTS_CONNECTION_STRING = module.monitoring.application_insights_connection_string
    STORAGE_ACCOUNT_NAME                  = module.storage.storage_account_names["logs"]
    KEY_VAULT_URI                         = module.keyvault.vault_uri
  })
  tags = var.tags
}

module "static_webapp" {
  source              = "../../modules/static-webapp"
  name                = var.static_webapp_name
  resource_group_name = module.resource_group.name
  location            = var.static_webapp_location
  sku_tier            = var.static_webapp_sku_tier
  sku_size            = var.static_webapp_sku_size
  tags                = var.tags
}

resource "azurerm_role_assignment" "linux_webapp_acr_pull" {
  scope                = module.acr.id
  role_definition_name = "AcrPull"
  principal_id         = module.linux_webapp.principal_id
}
