variable "location" { type = string }
variable "static_webapp_location" { type = string }
variable "resource_group_name" { type = string }
variable "vnet_name" { type = string }
variable "vnet_address_space" { type = list(string) }
variable "subnets" { type = map(list(string)) }
variable "service_principal_name" { type = string }
variable "log_analytics_name" { type = string }
variable "app_insights_name" { type = string }
variable "key_vault_name" { type = string }
variable "key_vault_secrets" {
  type      = map(string)
  sensitive = true
}
variable "acr_name" { type = string }
variable "acr_sku" { type = string }
variable "aks_name" { type = string }
variable "aks_dns_prefix" { type = string }
variable "aks_node_count" { type = number }
variable "aks_node_vm_size" { type = string }
variable "linux_vm_name" { type = string }
variable "linux_admin_username" { type = string }
variable "linux_ssh_public_key" { type = string }
variable "linux_vm_size" { type = string }
variable "windows_vm_name" { type = string }
variable "windows_admin_username" { type = string }
variable "windows_admin_password" {
  type      = string
  sensitive = true
}
variable "windows_vm_size" { type = string }
variable "linux_webapp_plan_name" { type = string }
variable "linux_webapp_name" { type = string }
variable "linux_webapp_docker_image" { type = string }
variable "windows_webapp_plan_name" { type = string }
variable "windows_webapp_name" { type = string }
variable "windows_webapp_dotnet_version" { type = string }
variable "webapp_sku_name" { type = string }
variable "static_webapp_name" { type = string }
variable "static_webapp_sku_tier" { type = string }
variable "static_webapp_sku_size" { type = string }
variable "storage_accounts" {
  type = map(object({
    name                     = string
    account_tier             = string
    account_replication_type = string
    containers               = list(string)
  }))
}
variable "common_app_settings" {
  type    = map(string)
  default = {}
}
variable "tags" {
  type    = map(string)
  default = {}
}
