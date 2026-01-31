resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "main-db-subnet-group"
  subnet_ids = [aws_subnet.private_3a.id, aws_subnet.private_4b.id]

  tags = {
    Name = "My DB subnet group"
  }
}

resource "aws_db_instance" "mysql_instance" {
  identifier           = "my-mysql-instance"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0" 
  username             = "admin"
  password             = "admin123#" 
  db_subnet_group_name = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  parameter_group_name = aws_db_parameter_group.mysql_parameter-SG1.name
  publicly_accessible  = false
  skip_final_snapshot  = true
  tags = {
    Name = "My MySQL Instance"
  }
}

resource "aws_db_parameter_group" "mysql_parameter-SG1" {
  name   = "rds-pg"
  family = "mysql8.0"

  parameter {
    name  = "character_set_server"
    value = "utf8"
  }

  parameter {
    name  = "character_set_client"
    value = "utf8"
  }
}


