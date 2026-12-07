variable "resource_group_name" {
  type = string

}

variable "location" {
  type = string

}
#----------------------------------------
variable "vnet_name" {
  type = string

}
variable "address_space" {
  type = list(string)

}

#--------------------------------------------------
variable "subnets" {
  type = map(string)

}
variable "subnet_delegation" {
  type    = map(bool)
  default = {}
}


#-----------------------------
variable "nsg_names" {
  type = map(string)
}
variable "security_rules" {
  type = map(object({
    name             = string
    nsg_key          = string
    priority         = number
    destination_port = string
    source_address   = string
    source_port      = string
  }))



}
#--------------------------------------
variable "vms" {
  type = map(object({
    name = string
    size = string
  }))

}
variable "admin_username" {
  type = string


}
variable "admin_password" {
  type      = string
  sensitive = true

}
#---------------------------------------

variable "appgw_name" {
  type = string
}

variable "public_ip_name" {
  type = string


}
#--------------------------------------------
variable "mysql_server_name" {
  type = string

}

variable "mysql_admin_username" {
  type = string

}
variable "mysql_admin_password" {
  type = string

}
variable "mysql_sku_name" {
  type = string

}
variable "database_name" {
  type = string

}
variable "mysql_version" {
  type = string

}
#------------------------