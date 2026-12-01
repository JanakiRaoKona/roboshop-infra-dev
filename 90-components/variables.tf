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
    user = {
      rule_priority = 20
      app_version   = "v4"
    }
    cart = {
      rule_priority = 30
      app_version   = "v4"
    }

  }

}

