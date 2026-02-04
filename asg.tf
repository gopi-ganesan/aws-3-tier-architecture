resource "aws_autoscaling_group" "web_asg" {
  name = "web-asg"

  min_size         = 2
  max_size         = 4
  desired_capacity = 2

  vpc_zone_identifier = [
    aws_subnet.public_1a.id,
    aws_subnet.public_2b.id
  ]

  launch_template {
    id      = aws_launch_template.web_server_template.id
    version = aws_launch_template.web_server_template.latest_version
  }

  target_group_arns = [
    aws_lb_target_group.web_tg.arn
  ]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  tag {
    key                 = "Name"
    value               = "web-asg-instance"
    propagate_at_launch = true
  }

  depends_on = [
    aws_lb_target_group.web_tg
  ]
}
resource "aws_autoscaling_group" "app_asg" {
  name = "app-asg"

  min_size         = 2
  max_size         = 4
  desired_capacity = 2

  vpc_zone_identifier = [
    aws_subnet.private_1a.id,
    aws_subnet.private_2b.id
  ]

  launch_template {
    id      = aws_launch_template.app_server_template.id
    version = aws_launch_template.app_server_template.latest_version
  }

  target_group_arns = [
    aws_lb_target_group.internal_app_tg.arn
  ]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  tag {
    key                 = "Name"
    value               = "app-asg-instance"
    propagate_at_launch = true
  }

  depends_on = [
    aws_lb_target_group.internal_app_tg
  ]
}
