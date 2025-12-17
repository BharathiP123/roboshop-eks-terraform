# data "aws_ssm_parameter" "backend_alb_sg_id" {
#     name = "/${var.projectname}/${var.environment}/backend_alb_sg_id"
# }

data "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.projectname}/${var.environment}/public_sub_ids"
}

data "aws_route53_zone" "zone_id" {
  name         = "bpotla.com"
  private_zone = false
}

data "aws_ssm_parameter" "ingress_alb_sg_id" {
    name = "/${var.projectname}/${var.environment}/ingress_alb_sg_id"
}

data "aws_ssm_parameter" "ingress_certficate_arn" {
    name = "/${var.projectname}/${var.environment}/ingress_acm_certificate_arn"
}
