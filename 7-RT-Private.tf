// create private route table for private subnet 1 and 2 with zero trust policy

resource "aws_route_table" "private_route_table_1" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gateway_1.id
  }
  tags = {
    Name = "private_route_table_1"
  }
  depends_on = [aws_vpc.vpc]
}

resource "aws_route_table" "private_route_table_2" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gateway_2.id
  }
  tags = {
    Name = "private_route_table_2"
  }
  depends_on = [aws_vpc.vpc]
}

// create private route table association for private subnet 1 and 2 with zero trust policy

resource "aws_route_table_association" "private_route_table_association_1" {
  subnet_id      = aws_subnet.private-subnet-1.id
  route_table_id = aws_route_table.private_route_table_1.id
  depends_on     = [aws_subnet.private-subnet-1]
}

resource "aws_route_table_association" "private_route_table_association_2" {
  subnet_id      = aws_subnet.private-subnet-2.id
  route_table_id = aws_route_table.private_route_table_2.id
  depends_on     = [aws_subnet.private-subnet-2]
}
