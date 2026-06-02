resource "azurerm_storage_account" "this" {
  for_each                 = var.storage_accounts
  name                     = each.value.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  min_tls_version          = "TLS1_2"
  tags                     = var.tags
}

locals {
  containers = flatten([
    for account_key, account in var.storage_accounts : [
      for container_name in account.containers : {
        account_key    = account_key
        container_name = container_name
      }
    ]
  ])
}

resource "azurerm_storage_container" "this" {
  for_each              = { for c in local.containers : "${c.account_key}-${c.container_name}" => c }
  name                  = each.value.container_name
  storage_account_id    = azurerm_storage_account.this[each.value.account_key].id
  container_access_type = "private"
}
