locals {
  frontend_alb_sg_id  = data.aws_ssm_parameter.frontend_alb_sg_id.value
  public_subnet_ids   = split(",", data.aws_ssm_parameter.public_subnet_ids.value) # load balancer need list of subnets thats why we remove [0]
  frontend_alb_certificate_arn = data.aws_ssm_parameter.frontend_alb_certificate_arn.value

  comman_name = "${var.project}-${var.environment}"
  comman_tags = {
    Project     = var.project
    Environment = var.environment
    Terraform   = true


  }

}


