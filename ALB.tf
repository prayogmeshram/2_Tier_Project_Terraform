// create a application load balancer with zero trust policy
resource "aws_lb" "app_lb" {
  name               = "app-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.app_sg.id]
  subnets            = [aws_subnet.public_subnet_1.id, aws_subnet.public_subnet_2.id]

  enable_deletion_protection       = false
  enable_http2                     = true
  enable_cross_zone_load_balancing = true

  tags = {
    Name = "app-lb"
  }
}

// create a target group for the load balancer with zero trust policy
resource "aws_lb_target_group" "app_tg" {
  name             = "app-tg"
  port             = 80
  protocol         = "HTTP"
  vpc_id           = aws_vpc.vpc.id
  ip_address_type  = "ipv4"
  protocol_version = "HTTP1"

  health_check {
    healthy_threshold   = 5
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200-299"
  }

  tags = {
    Name = "app-tg"
  }
}

// create a listener for the load balancer with zero trust policy
resource "aws_lb_listener" "app_listener" {
  load_balancer_arn = aws_lb.app_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app_tg.arn
  }

  tags = {
    Name = "app-listener"
  }
}

// create a target group attachment for the load balancer with zero trust policy
resource "aws_lb_target_group_attachment" "app_tg_attachment_1" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.app_server_1.id
  port             = 80

  depends_on = [aws_lb_target_group.app_tg, aws_instance.app_server_1]
}

resource "aws_lb_target_group_attachment" "app_tg_attachment_2" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.app_server_2.id
  port             = 80

  depends_on = [aws_lb_target_group.app_tg, aws_instance.app_server_2]
}