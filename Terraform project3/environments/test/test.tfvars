location               = "westeurope"
static_webapp_location = "westeurope"

resource_group_name = "rg-nebula-4827-test"
vnet_name           = "vnet-orion-9152-test"
vnet_address_space  = ["10.42.0.0/16"]

subnets = {
  snet-aks        = ["10.42.1.0/24"]
  snet-linux-vm   = ["10.42.2.0/24"]
  snet-windows-vm = ["10.42.3.0/24"]
  snet-webapps    = ["10.42.4.0/24"]
}

service_principal_name = "sp-pegasus-6319-test"
log_analytics_name     = "law-atlas-2847-test"
app_insights_name      = "appi-comet-6723-test"
key_vault_name         = "kv-orbit-3782-test"

key_vault_secrets = {
  app-secret-random-1187 = "replace-this-secret-value"
}

acr_name = "acrphoenix7318test"
acr_sku  = "Standard"

aks_name         = "aks-dragon-6241-test"
aks_dns_prefix   = "dragon6241test"
aks_node_count   = 2
aks_node_vm_size = "Standard_DS2_v2"

linux_vm_name         = "vm-linux-raven-4418"
linux_admin_username = "azurelinux"
linux_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDreplace-with-your-real-public-key dev@example"
linux_vm_size         = "Standard_B2s"

windows_vm_name           = "vm-win-falcon-9927"
windows_admin_username   = "azureadmin"
windows_admin_password   = "ReplaceWithAComplexPassword123!"
windows_vm_size           = "Standard_B2s"

linux_webapp_plan_name  = "asp-linux-lotus-2931-test"
linux_webapp_name       = "app-linux-lotus-2931-test"
linux_webapp_docker_image = "nginx:latest"

windows_webapp_plan_name       = "asp-win-saturn-4852-test"
windows_webapp_name            = "app-win-saturn-4852-test"
windows_webapp_dotnet_version  = "v8.0"

webapp_sku_name = "B1"

static_webapp_name     = "stapp-solar-7312-test"
static_webapp_sku_tier = "Free"
static_webapp_sku_size = "Free"

storage_accounts = {
  appdata = {
    name                     = "stnova8142test"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    containers               = ["appdata", "uploads"]
  }
  logs = {
    name                     = "stcosmos5711test"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    containers               = ["logs", "diagnostics"]
  }
}

common_app_settings = {
  ENVIRONMENT_NAME = "test"
  OWNER            = "devops-training"
}

tags = {
  environment = "test"
  project     = "enterprise-platform"
  owner       = "devops-training"
}
