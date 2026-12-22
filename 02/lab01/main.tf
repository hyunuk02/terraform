#######
# 
#######
# 1. VPC 생성
# 2. IGW 생성 및 VPC에 연결
# 3. Public Subnet 생성
# 4. Public Routint Table 생성 및 연결
###############
provider "aws" {
  region = "us-east-2"
}

#
# 1. VPC 생성
#
# * VPC CIDR block: 10.0.0.0/16
# *
resource "aws_vpc" "myVPC" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = {
    Name = "myVPC"
  }
}

# 2. IGW 생성 및 VPC에 연결
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.myVPC.id

  tags = {
    Name = "myVPC"
  }
}

# 3. Public Subnet 생성
resource "aws_subnet" "myPubSN" {
  vpc_id     = aws_vpc.myVPC.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "myPubSN"
  }
  map_public_ip_on_launch = true
}

# 4. Public Routint Table 생성 및 연결
resource "aws_route_table" "myPubRT" {
  vpc_id = aws_vpc.myVPC.id

  route {
    cidr_block = "0.0.0.0"
    gateway_id = aws_internet_gateway.myIGW.id
  }

  tags = {
    Name = "myPubRT"
  }
}

resource "aws_route_table_association" "example" {
  subnet_id      = aws_subnet.myPubSN.id
  route_table_id = aws_route_table.myPubRT.id
}