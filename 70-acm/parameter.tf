resource "aws_ssm_parameter" "aws_certificate_arn " {

  name      = "/${var.project}/${var.environment}/aws_certificate_arn"
  type      = "String"
  value     = aws_acm_certificate.roboshop.arn
  overwrite = true
}
