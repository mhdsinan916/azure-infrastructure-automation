variable "association" {
  type = map(object({
    subnet_id = string
    nsg_id    = string
  }))

}