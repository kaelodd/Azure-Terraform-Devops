resource "azurerm_storage_account" "general" {
  name                     = var.general_storage_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  min_tls_version          = "TLS1_2"
  tags                     = var.tags
}

resource "azurerm_storage_account" "premium_files" {
  name                     = var.premium_storage_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Premium"
  account_replication_type = "LRS"
  account_kind             = "FileStorage"
  min_tls_version          = "TLS1_2"
  tags                     = var.tags
}

resource "azurerm_storage_container" "apps" {
  name                  = "apps"
  storage_account_name  = azurerm_storage_account.general.name
  container_access_type = "private"
}

resource "azurerm_storage_share" "files" {
  name                 = "appfiles"
  storage_account_name = azurerm_storage_account.premium_files.name
  quota                = 100
}
