resource "aws_route53_record" "backend_alb" {
  zone_id = var.aws_zone_id
  name    = "*.backend-alb-${var.environment}.${var.domain_name}"
  type    = "A"
  # ttl     = 1
  alias {
    name                   = aws_lb.backend.dns_name
    zone_id                = aws_lb.backend.zone_id
    evaluate_target_health = true
  }

  allow_overwrite = true
}
