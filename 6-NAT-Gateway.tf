// create nat gateway for public subnet 1 and 2 with zero trust policy

resource "aws_eip" "nat_eip_1" {
  domain = "vpc"
  tags = {
    Name = "nat_eip_1"
  }
  depends_on = [aws_vpc.vpc]
}

resource "aws_nat_gateway" "nat_gateway_1" {
  allocation_id = aws_eip.nat_eip_1.id
  subnet_id     = aws_subnet.public_subnet_1.id
  tags = {
    Name = "nat_gateway_1"
  }
  depends_on = [aws_subnet.public_subnet_1]
}

resource "aws_eip" "nat_eip_2" {
  domain = "vpc"
  tags = {
    Name = "nat_eip_2"
  }
  depends_on = [aws_vpc.vpc]

}

resource "aws_nat_gateway" "nat_gateway_2" {
  allocation_id = aws_eip.nat_eip_2.id
  subnet_id     = aws_subnet.public_subnet_2.id
  tags = {
    Name = "nat_gateway_2"
  }
  depends_on = [aws_subnet.public_subnet_2]
}