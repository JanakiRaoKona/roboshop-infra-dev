resource "aws_lb" "frontend" {
  name               = "${local.comman_name}-frontend"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [local.frontend_alb_sg_id]
  subnets            = local.public_subnet_ids

  enable_deletion_protection = false # for practice purpose it will be false other wise actual value is true 

  tags = merge(
    local.comman_tags,
    {
      Name = "${local.comman_name}-frontend"
    }
  )
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.frontend.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = local.frontend_alb_certificate_arn


  # default rule 
  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/html"
      message_body = "<h1>I am from frontend ALB TLS </h1>"
      status_code  = "200"
    }
  }
}

resource "aws_route53_record" "frontend_alb" {
  zone_id = var.aws_zone_id
  name    = "${var.project}-${var.environment}.${var.domain_name}" # roboshop-dev-janakiraodevops.online 
  type    = "A"
  # ttl     = 1

  alias {
    name                   = aws_lb.frontend.dns_name
    zone_id                = aws_lb.frontend.zone_id
    evaluate_target_health = true
  }

  allow_overwrite = true
}

