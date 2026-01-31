resource "aws_nat_gateway" "nat_gw" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_1a.id   # first public subnet

  depends_on = [aws_internet_gateway.igw]

  tags = {
    Name = "main-nat-gateway"
  }
}
