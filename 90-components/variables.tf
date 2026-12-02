variable "project" {
  default = "roboshop"
}
variable "environment" {
  default = "dev"
}
variable "aws_zone_id" {
  default = "Z03779601M3DCD1PTYF54"
}
variable "domain_name" {
  default = "janakiraodevops.online"
}

variable "components" {
  type = map(any)
  default = {
    frontend = {
      rule_priority = 10 # this is single listener so no worry you can give any number 
      app_version   = "v4"
    }

    # user = {
    #   rule_priority = 20
    #   app_version   = "v4"
    # }
    # cart = {
    #   rule_priority = 30
    #   app_version   = "v4"
    # }
    # shipping = {
    #   rule_priority = 40
    #   app_version   = "v4"
    # }
    # payment = {
    #   rule_priority = 50
    #   app_version   = "v4"
    # }

  }

}

