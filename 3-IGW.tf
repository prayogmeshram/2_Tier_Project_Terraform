// create a igw with zero trust policy attached
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    Name = "igw"
  }
  depends_on = [aws_vpc.vpc]
}