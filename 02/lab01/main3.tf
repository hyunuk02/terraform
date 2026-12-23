# ################
# # 1. Public Subnet에 NAT Gateway 추가
# # 2.  Private Subnet 생성
# # 3. Private Subnet을 위한 Routing Table 생성 및 연결
# # * default route(NAT Gateway)
# # 4. EC2 생성
# # security Group
# # 5. EC2 생성
# # * private subnet 지정
# # * user_data
# # * keypair
# # * security group
# ################
# #
# # 1. Public Subnet에 NAT Gateway 추가
# #
# # * EIP 추가하고 NAT Gateway 추가/EIP 할당
# resource "aws_eip" "myEIP" {
#   domain   = "vpc"
# }


# resource "aws_nat_gateway" "example" {
#   allocation_id = aws_eip.myEIP.id
#   subnet_id     = aws_subnet.myPubSN.id

#   tags = {
#     Name = "myNAT-GW"
#   }

#   # To ensure proper ordering, it is recommended to add an explicit dependency
#   # on the Internet Gateway for the VPC.
#   depends_on = [aws_internet_gateway.myIGW]
# }



# # 2.  Private Subnet 생성
# resource "aws_subnet" "myPriSN" {
#     vpc_id      = aws_vpc.myVPC.id
#     cidr_block = "0.0.0.0/0"
# }


# # 3. Private Subnet을 위한 Routing Table 생성 및 연결
# resource "aws_route_table" "myPriSN" {
#   vpc_id = aws_vpc.myVPC.id

#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_internet_gateway.myNAT-GW.id
#   }

#   tags = {
#     Name = "myPriRT"
#   }
# }
# resource "aws_route_table_association" "myPriRTassoc" {
#   subnet_id      = aws_subnet.myPriSN.id
#   route_table_id = aws_route_table.myPubRT.id
# }


# # * default route(NAT Gateway)
# # 4. EC2 생성
# resource "aws_security_group" "myPriSG" {
#   name        = "myPriSG"
#   description = "Allow 80,22 inbound traffic and all outbound traffic"
#   vpc_id      = aws_vpc.myVPC.id

#   tags = {
#     Name = "myVPC"
#   }
# }

# resource "aws_vpc_security_group_ingress_rule" "allow_myPriSG_80" {
#   security_group_id = aws_security_group.myPriSG.id
#   cidr_ipv4         = "0.0.0.0/0"
#   from_port         = 80
#   ip_protocol       = "tcp"
#   to_port           = 80
# }

# resource "aws_vpc_security_group_ingress_rule" "allow_myPriSG_22" {
#   security_group_id = aws_security_group.myPriSG.id
#   cidr_ipv4         = "0.0.0.0/0"
#   from_port         = 2
#   ip_protocol       = "tcp"
#   to_port           = 2
# }

# resource "aws_vpc_security_group_egress_rule" "allow_out_myPriSG" {
#   security_group_id = aws_security_group.myPriSG.id
#   cidr_ipv4         = "0.0.0.0/0"
#   ip_protocol       = "-1" # semantically equivalent to all ports
# }

# # security Group
# # 5. EC2 생성
# # * private subnet 지정
# # * user_data
# # * keypair
# # * security group
