data "aws_ami" "ami_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}


# Create a Launch Template
resource "aws_launch_template" "web_server_template" {
  name_prefix   = "web-server-lt-"
  image_id      = data.aws_ami.ami_linux.id
  instance_type = "t2.micro"

  user_data = base64encode(<<EOF
#!/bin/bash
yum update -y
yum install -y nginx
systemctl start nginx
systemctl enable nginx
EOF
  )

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.web_sg.id]
  }
}


# Create a Launch Template for application servers
resource "aws_launch_template" "app_server_template" {
  name_prefix   = "app-server-lt-"
  image_id      = data.aws_ami.ami_linux.id
  instance_type = "t2.micro"

  user_data = base64encode(<<EOF
      #!/bin/bash
      yum update -y
      yum install -y httpd
      systemctl start httpd
      systemctl enable httpd
      EOF
  )

  vpc_security_group_ids = [aws_security_group.app_sg.id]

  network_interfaces {
    associate_public_ip_address = false
  }
}

