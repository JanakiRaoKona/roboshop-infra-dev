locals {
  comman_name = "${var.project}-${var.environment}"
  comman_tags = {
    Project     = var.project
    Environment = var.environment
    Terraform   = true


  }

}


