# #using open source module for this

# module "catalogue" {
#   source = "terraform-aws-modules/security-group/aws"

#   name        = "${local.common_name_suffix}-catalogue"
#   description = "Security group for catalogue with custom ports open within VPC, egress all traffic"
#   vpc_id      = data.aws_ssm_parameter.vpc_id.value
# }




#terraform-aws-sg module develop chesina tarvata, malli adhi use cheskoni sg ni create chesthunam, below code


module "sg_mod" {
  count=length(var.sg_names)
  source = "git::https://github.com/Manisha271902-hub/terraform-aws-sg.git?ref=main"

  # name="allow-all"
  # description = "THis is to allow ...."
  # vpc_id="vpc-jkjkjk"

  
  project_name=var.project_name
  environment=var.environment
  sg_name        = var.sg_names[count.index]
  sg_description = "This sg is getting created for ${var.sg_names[count.index]}"
  vpc_id  = local.vpc_id
  # vpc_id=data.aws_ssm_parameter.vpc_id.value

}

#frontend allowing traffic from frontend alb
resource "aws_security_group_rule" "frontend_frontend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  security_group_id = module.sg_mod[9].sg_id #frontend_sg id idhi
  source_security_group_id = module.sg_mod[11].sg_id #frontend-alb-sg-id
}
