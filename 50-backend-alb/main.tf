#load balancer setup anedhi ikadnundi start, back nundu ravali kabatti first backend lb creting 

#creating backend load balancer here

#steps
#load balancer create cheyali
#next listener 

resource "aws_lb" "backend_alb" {
  name               = "${local.common_name_suffix}-backend-alb"  #roboshop-dev-backend-alb
  internal           = true
  load_balancer_type = "application"
  security_groups    = [local.backend_alb_sg_id]
  subnets            = [local.public_subnet_ids]

  enable_deletion_protection = true  #prevents accidental deletion from UI

#not needed at present
#   access_logs {
#     bucket  = aws_s3_bucket.lb_logs.id
#     prefix  = "test-lb"
#     enabled = true
#   }

  tags = {
    Environment = "production"
  }
}

#listener - backend-alb listening on port 80
resource "aws_lb_listener" "backend" {
  load_balancer_arn = aws_lb.backend_alb.arn
  port              = "80"
  protocol          = "HTTP"
  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "Hey i am from backend ALB HTTP"
      status_code  = "200"
    }
  }
}