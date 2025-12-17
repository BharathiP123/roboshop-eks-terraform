resource "aws_ssm_parameter" "ingress_certificate_arn" {
  name  = "/${var.projectname}/${var.environment}/ingress_acm_certificate_arn"
  type  = "String"
  value = aws_acm_certificate.roboshop.arn
}