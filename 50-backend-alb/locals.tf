locals {
  backend_alb_sg_id  = data.aws_ssm_parameter.backend_alb_sg_id.value
  private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value) # load balancer need list of subnets thats why we remove [0]
  comman_name        = "${var.project}-${var.environment}"
  comman_tags = {
    Project     = var.project
    Environment = var.environment
    Terraform   = true


  }

}


