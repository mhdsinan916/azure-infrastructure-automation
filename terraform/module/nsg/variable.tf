variable "nsg_names" {
  type = map(string)


}
variable "location" {
  type = string


}
variable "resource_group_name" {
  type = string

}
variable "security_rules" {
  type = map(object({
    name             = string
    nsg_key          = string
    priority         = number
    destination_port = string
    source_port      = string
    source_address   = string
  }))

}