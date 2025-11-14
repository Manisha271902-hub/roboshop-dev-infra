# resource "aws_security_group_rule" "frontend_frontend_alb" {
#   type              = "ingress"
#   from_port         = 80
#   to_port           = 80
#   protocol          = "tcp"
#   security_group_id = module.sg_mod[9].sg_id #frontend_sg id idhi
#   source_security_group_id = module.sg_mod[11].sg_id #frontend-alb-sg-id
# }
