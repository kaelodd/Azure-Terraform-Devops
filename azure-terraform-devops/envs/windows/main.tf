locals {
  prefix = "${var.project}-${var.environment}"
  suffix = substr(replace(md5(local.prefix), "-", ""), 0, 6)
  tags = {
    project     = var.project
    environment = var.environment
    managed_by  = "terraform"
  }
}

module "rg" {
  source   = "../../modules/resource_group"
  name     = "rg-${local.prefix}"
  location = var.location
  tags     = local.tags
}

module "network" {
  source              = "../../modules/network"
  environment         = var.environment
  os_type             = "windows"
  vnet_name           = "vnet-${local.prefix}"
  address_space       = ["10.30.0.0/16"]
  vm_subnet_prefix    = "10.30.1.0/24"
  aks_subnet_prefix   = "10.30.2.0/23"
  admin_source_cidr   = var.admin_source_cidr
  location            = module.rg.location
  resource_group_name = module.rg.name
  tags                = local.tags
}

module "storage" {
  source               = "../../modules/storage"
  general_storage_name = "st${var.project}${var.environment}${local.suffix}"
  premium_storage_name = "pf${var.project}${var.environment}${local.suffix}"
  location             = module.rg.location
  resource_group_name  = module.rg.name
  tags                 = local.tags
}

module "acr" {
  source              = "../../modules/acr"
  name                = "acr${var.project}${var.environment}${local.suffix}"
  location            = module.rg.location
  resource_group_name = module.rg.name
  sku                 = "Basic"
  tags                = local.tags
}

module "app_service" {
  source               = "../../modules/app_service"
  os_type              = "windows"
  plan_name            = "asp-${local.prefix}"
  web_app_name         = "app-${local.prefix}-${local.suffix}"
  location             = module.rg.location
  resource_group_name  = module.rg.name
  acr_id               = module.acr.id
  acr_login_server     = module.acr.login_server
  container_image      = "sample/nginx:latest"
  storage_account_name = module.storage.general_storage_name
  tags                 = local.tags
}

module "static_web_app" {
  source              = "../../modules/static_web_app"
  name                = "swa-${local.prefix}-${local.suffix}"
  location            = module.rg.location
  resource_group_name = module.rg.name
  tags                = local.tags
}

module "vm" {
  source              = "../../modules/vm"
  os_type             = "windows"
  vm_name             = "vm-${local.prefix}"
  location            = module.rg.location
  resource_group_name = module.rg.name
  subnet_id           = module.network.vm_subnet_id
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  tags                = local.tags
}

module "aks" {
  source              = "../../modules/aks"
  name                = "aks-${local.prefix}"
  dns_prefix          = "aks-${local.prefix}"
  location            = module.rg.location
  resource_group_name = module.rg.name
  subnet_id           = module.network.aks_subnet_id
  acr_id              = module.acr.id
  node_count          = 2
  tags                = local.tags
}

module "service_principal" {
  source       = "../../modules/service_principal"
  display_name = "sp-${local.prefix}"
  scope        = module.rg.id
}
