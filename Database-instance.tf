// create database instance with zero trust policy

resource "aws_db_subnet_group" "database-sg" {
  name       = "my-db-subnet-group"
  subnet_ids = [aws_subnet.private-subnet-1.id, aws_subnet.private-subnet-2.id]
}

resource "aws_db_instance" "db_instance" {
  identifier             = "my-db-instance"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  storage_type           = "gp2"
  username               = "prayogdb"
  password               = "PrayogDB1234"
  db_name                = "mydb"
  db_subnet_group_name   = aws_db_subnet_group.database-sg.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  skip_final_snapshot    = true
  tags = {
    Name = "my-db-instance"
  }
}