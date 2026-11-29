locals {
  ami_id = data.aws_ami.join_devops.id
  catalogue_sg_id   = data.aws_ssm_parameter.catalogue_sg_id.value
  private_subnet_id = split(",", data.aws_ssm_parameter.private_subnet_ids.value)[0]
  comman_name       = "${var.project}-${var.environment}"
  comman_tags = {
    Project     = var.project
    Environment = var.environment
    Terraform   = true


  }

}


