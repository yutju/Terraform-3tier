# VPC 및 IGW
resource "aws_vpc" "main" {
  cidr_block           = "10.1.0.0/16"
  enable_dns_hostnames = true
  tags                 = { Name = "3tier-vpc" }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags   = { Name = "3tier-igw" }
}

# Public Subnets
resource "aws_subnet" "pub_a1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.1.1.0/24"
  availability_zone = "ap-northeast-2a"
  map_public_ip_on_launch = true
  tags              = { Name = "pub-sub-a1" }
}

resource "aws_subnet" "pub_c1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.1.2.0/24"
  availability_zone = "ap-northeast-2c"
  map_public_ip_on_launch = true
  tags              = { Name = "pub-sub-c1" }
}

# Private Subnets (Web & DB)
resource "aws_subnet" "pri_web_a1" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.1.3.0/24"
  availability_zone = "ap-northeast-2a"
  tags = { Name = "pri-web-a1" }
}

resource "aws_subnet" "pri_web_c1" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.1.4.0/24"
  availability_zone = "ap-northeast-2c"
  tags = { Name = "pri-web-c1" }
}

resource "aws_subnet" "pri_db_a2" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.1.5.0/24"
  availability_zone = "ap-northeast-2a"
  tags = { Name = "pri-db-a2" }
}

resource "aws_subnet" "pri_db_c2" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.1.6.0/24"
  availability_zone = "ap-northeast-2c"
  tags = { Name = "pri-db-c2" }
}

# NAT Gateway (Public A1에 위치)
resource "aws_eip" "nat_eip" { domain = "vpc" }
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.pub_a1.id
  tags          = { Name = "3tier-nat" }
}

# 라우팅 테이블: Public (IGW 연결)
resource "aws_route_table" "pub_rt" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "pub_a1_assoc" {
  subnet_id      = aws_subnet.pub_a1.id
  route_table_id = aws_route_table.pub_rt.id
}

# 라우팅 테이블: Private (NAT GW 연결)
resource "aws_route_table" "pri_rt" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }
}

resource "aws_route_table_association" "pri_web_a1_assoc" {
  subnet_id      = aws_subnet.pri_web_a1.id
  route_table_id = aws_route_table.pri_rt.id
}