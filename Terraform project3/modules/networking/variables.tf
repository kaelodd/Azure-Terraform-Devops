variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "address_space" { type = list(string) }
variable "subnets" {
  description = "Map of subnet names to address prefixes."
  type        = map(list(string))
}
variable "tags" {
  type    = map(string)
  default = {}
}
