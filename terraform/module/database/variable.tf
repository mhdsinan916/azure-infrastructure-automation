variable "resource_group_name" {
  type = string

}
variable "mysql_server_name" {
  type = string

}
variable "vnet_id" {
  type = string

}
variable "location" {
  type = string

}
variable "database_subnet_id" {
  type = string

}
variable "mysql_admin_username" {
  type = string

}
variable "mysql_admin_password" {
  type      = string
  sensitive = true

}
variable "mysql_sku_name" {
  type = string

}
variable "mysql_version" {
  type = string

}
variable "database_name" {
  type = string

}
