
module "resource" {
  source              = "./module/resource"
  resource_group_name = var.resource_group_name
  location            = var.location
}
#--------------------------------------------------
module "vnet" {
  source              = "./module/vnet"
  resource_group_name = var.resource_group_name
  location            = var.location
  vnet_name           = var.vnet_name
  address_space       = var.address_space


}
#=-----------------------------------------------------


module "subnets" {
  source              = "./module/subnet"
  resource_group_name = var.resource_group_name
  vnet_name           = var.vnet_name
  subnets             = var.subnets

  subnet_delegation = var.subnet_delegation
  depends_on        = [module.vnet]


}
#---------------------------------------------------------
module "nsg" {
  source = "./module/nsg"

  nsg_names           = var.nsg_names
  location            = var.location
  resource_group_name = var.resource_group_name
  security_rules      = var.security_rules

  depends_on = [module.subnets]


}
#----------------------------------------------
#associate nsg in sbnet

module "nsg-association" {
  source = "./module/nsg-association"

  association = {
    frontend = {
      subnet_id = module.subnets.subnet_ids["frontendwaysubnet"]
      nsg_id    = module.nsg.nsg_ids["frontend"]
    }

    backend = {
      subnet_id = module.subnets.subnet_ids["backendwaysubnet"]
      nsg_id    = module.nsg.nsg_ids["backend"]
    }

    database = {
      subnet_id = module.subnets.subnet_ids["databasewaysubnet"]
      nsg_id    = module.nsg.nsg_ids["database"]
    }
  }
}

#---------------------------------------------
module "vm" {
  source = "./module/vm"

  vms = var.vms
  subnet_ids = {
    frontend = module.subnets.subnet_ids["frontendwaysubnet"]
    backend  = module.subnets.subnet_ids["backendwaysubnet"]

  }
  resource_group_name = var.resource_group_name
  location            = var.location

  admin_username = var.admin_username
  admin_password = var.admin_password

  depends_on = [module.nsg-association]

}
#-------------------------------------------------------------------
module "application_gateway" {
  source = "./module/application-gateway"

  appgw_name          = var.appgw_name
  public_ip_name      = var.public_ip_name
  resource_group_name = var.resource_group_name
  location            = var.location

  appgw_subnet_id     = module.subnets.subnet_ids["appGatewaysubnet"]
  frontend_private_ip = module.vm.vm_private_ips["frontend"]

}

#--------------------------------------------

module "database" {
  source = "./module/database"

  resource_group_name = var.resource_group_name
  location            = var.location


  mysql_server_name    = var.mysql_server_name
  mysql_admin_username = var.admin_username
  mysql_admin_password = var.admin_password
  mysql_version        = var.mysql_version

  database_subnet_id = module.subnets.subnet_ids["databasewaysubnet"]
  vnet_id            = module.vnet.vnet_id

  mysql_sku_name = var.mysql_sku_name
  database_name  = var.database_name
}