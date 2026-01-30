# 1. Bastion Host (Public Subnet A1)
resource "aws_instance" "bastion" {
  ami           = "ami-0c9c942bd7bf113a2" 
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.pub_a1.id
  vpc_security_group_ids = [aws_security_group.bastion_sg.id]
  key_name      = "my-key"
  tags          = { Name = "Bastion-Host" }
}

# 2. Web Server A (Private Subnet Web A1)
resource "aws_instance" "web_a" {
  ami           = "ami-0c9c942bd7bf113a2"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.pri_web_a1.id # 10.1.3.0/24
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name      = "my-key"
  tags          = { Name = "Web-Server-A" }
}

# 3. Web Server C (Private Subnet Web C1)
resource "aws_instance" "web_c" {
  ami           = "ami-0c9c942bd7bf113a2"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.pri_web_c1.id # 10.1.4.0/24
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name      = "my-key"
  tags          = { Name = "Web-Server-C" }
}