# Recommended remote backend.
# Create this storage account/container first or use Azure DevOps to provision it.
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-9001"
    storage_account_name = "sttfstate9001"
    container_name       = "tfstate"
    key                  = "enterprise-platform-dev.tfstate"
  }
}
