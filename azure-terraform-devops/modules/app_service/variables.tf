variable "os_type" { type = string }
variable "plan_name" { type = string }
variable "web_app_name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "sku_name" { type = string default = "B1" }
variable "acr_id" { type = string }
variable "acr_login_server" { type = string }
variable "container_image" { type = string default = "sample/nginx:latest" }
variable "storage_account_name" { type = string }
variable "tags" { type = map(string) default = {} }
