resource "aws_db_subnet_group" "db_group" {
  # 이름을 숫자가 아닌 문자로 시작하도록 수정 (공백 절대 금지)
  name       = "three-tier-db-subnet-group"
  subnet_ids = [aws_subnet.pri_db_a2.id, aws_subnet.pri_db_c2.id]

  tags = {
    Name = "3tier-db-subnet-group"
  }
}

resource "aws_db_instance" "rds" {
  identifier           = "mydb-instance"
  engine               = "mysql"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20
  db_subnet_group_name = aws_db_subnet_group.db_group.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  multi_az             = true 
  db_name              = "mydb"
  username             = "admin"
  password             = "password123!" 
  skip_final_snapshot  = true
}