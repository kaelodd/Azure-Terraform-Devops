variable "name" { type = string }
variable "dns_prefix" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "subnet_id" { type = string }
variable "acr_id" { type = string }
variable "kubernetes_version" { type = string default = null }
variable "node_count" { type = number default = 2 }
variable "node_vm_size" { type = string default = "Standard_B2s" }
variable "tags" { type = map(string) default = {} }
