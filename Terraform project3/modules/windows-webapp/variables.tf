variable "plan_name" { type = string }
variable "app_name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "sku_name" {
  type    = string
  default = "B1"
}
variable "dotnet_version" {
  type    = string
  default = "v8.0"
}
variable "app_settings" {
  type    = map(string)
  default = {}
}
variable "tags" {
  type    = map(string)
  default = {}
}
