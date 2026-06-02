variable "subscription_id" { type = string }
variable "tenant_id" { type = string }
variable "location" { type = string default = "westeurope" }
variable "environment" { type = string default = "linux" }
variable "admin_username" { type = string default = "azureadmin" }
variable "admin_password" { type = string sensitive = true }
variable "admin_source_cidr" { type = string default = "0.0.0.0/0" }
variable "project" { type = string default = "devops" }
