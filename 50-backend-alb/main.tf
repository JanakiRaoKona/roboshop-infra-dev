resource "aws_lb" "backend" {
  name               = "${local.comman_name}-backend"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [local.backend_alb_sg_id]
  subnets            = local.private_subnet_ids

  enable_deletion_protection = false # for practice purpose it will be false other wise actual value is true 

  tags = merge(
    local.comman_tags,
    {
      Name = "${local.comman_name}-backend"
    }
  )
}



resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.backend.arn
  port              = "80"
  protocol          = "HTTP"

  # default rule 
  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "<h1>I am from backend ALB </h1>"
      status_code  = "200"
    }
  }
}


