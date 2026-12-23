
###################################
# 1. terraform / provider
# 2. EC2 Instance 생성 (user_data WEB:8080)
#    1) Security Group (8080)
#    2) EC2 생성
###################################

#
# 1. Terraform / Provider
#

terraform {
  required_version = ">= 1.17.3"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.25.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

#
# 2. Resource - EC2 Instance 생성
#

# 1) Security Group 생성

resource "aws_security_group" "allow_8080" {
  name        = "allow_8080"
  description = "Allow inbound HTTP traffic on port 8080"

  tags = {
    Name = "allow_8080"
  }
}

# Inbound Rule - TCP 8080

resource "aws_vpc_security_group_ingress_rule" "allow_8080_http" {
  security_group_id = aws_security_group.allow_8080.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 8080
  to_port     = 8080
  ip_protocol = "tcp"
}

# Outbound Rule - All Traffic

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_8080.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"
}

#
# 2) EC2 Instance 생성
#

resource "aws_instance" "myinstance" {
  ami                    = "ami-0f5fcdfbd140e4ab7"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_8080.id]

  # user_data 변경 시 EC2 재생성
  user_data_replace_on_change = true

  # WEB Server 실행 (8080)
  user_data = <<-EOF
    #!/bin/bash

    echo "Hello World" > index.html

    nohup busybox httpd -f -p 8080 &
  EOF

  tags = {
    Name = "My-First-Instance"
  }
}

#
# 3) Output
#

output "ec2_public_ip" {
  description = "EC2 Public IP"
  value       = aws_instance.myinstance.public_ip
}

output "web_url" {
  description = "WEB Server URL"
  value       = "http://${aws_instance.myinstance.public_ip}:8080"
}