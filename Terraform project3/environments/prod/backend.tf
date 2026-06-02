terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-9001"
    storage_account_name = "sttfstate9001"
    container_name       = "tfstate"
    key                  = "enterprise-platform-prod.tfstate"
  }
}
