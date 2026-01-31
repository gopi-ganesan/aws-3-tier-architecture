resource "aws_lb" "Internet_facing_alb" {  #internet facing ALB
  name               = "internet-facing-alb"
  internal           = var.Internet_facing_alb_internal
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]
  subnets = [
  aws_subnet.public_1a.id,
  aws_subnet.public_2b.id
  ]

  enable_deletion_protection = false

  tags = {
    Environment = "production"
  }
}

resource "aws_lb_target_group" "web_tg" {  #target group for web servers
  name     = "web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id  = aws_vpc.main.id

  target_type = "instance"

  health_check {
    path                = "/"
    protocol            = "HTTP"
    port                = "traffic-port"
    healthy_threshold   = 3
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
  }

  tags = {
    Name = "web-target-group"
  }
}

resource "aws_lb_listener" "web_listener" {  #listener for ALB
  load_balancer_arn = aws_lb.Internet_facing_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web_tg.arn
  }
}

# #internet facing ALB

resource "aws_lb" "Internal_alb" {
  name               = "alb-internal-app"
  internal           = var.Internal_alb_internal
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_in_gs.id]

  subnets = [
    aws_subnet.private_1a.id,
    aws_subnet.private_2b.id
  ]

  enable_deletion_protection = false

  tags = {
    Environment = "production"
  }
}


resource "aws_lb_target_group" "internal_app_tg" {  #target group for web servers
  name     = "internal-app-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id  = aws_vpc.main.id

  target_type = "instance"

  health_check {
    path                = "/"
    protocol            = "HTTP"
    port                = "traffic-port"
    healthy_threshold   = 3
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
  }

  tags = {
    Name = "internal-app-target-group"
  }
}

resource "aws_lb_listener" "internal_app_listener" {  #listener for ALB
  load_balancer_arn = aws_lb.Internal_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.internal_app_tg.arn
  }
}
