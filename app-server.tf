// create a linux server with zero trust policy
resource "aws_instance" "app_server_1" {
  ami                    = "ami-0f9de6e2d2f067fca"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  key_name               = "Tools"
  user_data              = file("install-apache.sh")
  tags = {
    Name = "app_server-1"
  }
  depends_on = [aws_security_group.app_sg, aws_subnet.public_subnet_1]
}

resource "aws_instance" "app_server_2" {
  ami                    = "ami-0f9de6e2d2f067fca"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_2.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  key_name               = "Tools"
  user_data              = file("install-apache.sh")
  tags = {
    Name = "app_server-2"
  }
  depends_on = [aws_security_group.app_sg, aws_subnet.public_subnet_2]
}