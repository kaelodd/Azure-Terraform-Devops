variable "environment" { type = string }
variable "os_type" { type = string }
variable "vnet_name" { type = string }
variable "address_space" { type = list(string) }
variable "vm_subnet_prefix" { type = string }
variable "aks_subnet_prefix" { type = string }
variable "admin_source_cidr" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "tags" { type = map(string) default = {} }
