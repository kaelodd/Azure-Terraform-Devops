variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "storage_accounts" {
  description = "Storage account map."
  type = map(object({
    name                     = string
    account_tier             = string
    account_replication_type = string
    containers               = list(string)
  }))
}
variable "tags" {
  type    = map(string)
  default = {}
}
