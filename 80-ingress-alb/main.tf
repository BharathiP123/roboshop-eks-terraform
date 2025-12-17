###This is for load balancer creation ,lister and target groups for roboshop project

resource "aws_lb" "ingress_alb" {
  name               = "${var.projectname}-${var.environment}-ingress"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [local.ingress_alb_sg_id]
  subnets            = local.public_subnet_id
  enable_deletion_protection = false

  tags = merge(
    local.common_tags,
    {
        Name = "${local.common_name_suffix}-ingress-alb"
    }

  )
}

## frontend alb listerns 

resource "aws_lb_listener" "ingress_end" {
  load_balancer_arn = aws_lb.ingress_alb.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-3-2021-06"
  certificate_arn   = local.ingres_certficate_arn

   default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "<h1>Hi, I am from HTTPS ingress ALB</h1>"
      status_code  = "200"
    }
  }
}


##create route 53  records alias for frontend alb 

resource "aws_route53_record" "ingress_alb_alias" {
  zone_id = local.zone_id
  name    = "*.${var.domain_name}"
  type    = "A"

  alias {
    name                   = aws_lb.ingress_alb.dns_name
    zone_id                = aws_lb.ingress_alb.zone_id
    evaluate_target_health = true
  }
}

###ssm parameter to store the alb listern arn 

resource "aws_ssm_parameter" "ingress_listener_arn" {
  name  = "/${var.projectname}/${var.environment}/ingress_alb_listener_arn"
  type  = "String"
  value = aws_lb_listener.ingress_end.arn
}
