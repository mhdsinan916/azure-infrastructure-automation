variable "vms" {
  type = map(object({
    name = string
    size = string
  }))

}
variable "subnet_ids" {
  type = map(string)

}
variable "resource_group_name" {
  type = string

}
variable "location" {
  type = string

}
variable "admin_username" {
  type = string


}
variable "admin_password" {
  type      = string
  sensitive = true

}