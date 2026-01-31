
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-route-table"
  }
}

resource "aws_route_table_association" "public_1a" {
  subnet_id      = aws_subnet.public_1a.id 
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_2b" {
  subnet_id      = aws_subnet.public_2b.id 
  route_table_id = aws_route_table.public_rt.id
}

#private route table


resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw.id  #the is an nat gateway
  }

  tags = {
    Name = "private-route-table"
  }
}

resource "aws_route_table_association" "private_1a" {
  subnet_id      = aws_subnet.private_1a.id 
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_2b" {
  subnet_id      = aws_subnet.private_2b.id 
  route_table_id = aws_route_table.private_rt.id
}
resource "aws_route_table_association" "private_3a" {
  subnet_id      = aws_subnet.private_3a.id 
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_4b" {
  subnet_id      = aws_subnet.private_4b.id 
  route_table_id = aws_route_table.private_rt.id
}

