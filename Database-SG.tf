resource "aws_security_group" "db_sg" {
  vpc_id = aws_vpc.vpc.id
  name   = "db_sg"
  tags = {
    Name = "db_sg"
  }
  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id] # Reference to application security group
    description     = "Allow MySQL access from application servers only"
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }
}