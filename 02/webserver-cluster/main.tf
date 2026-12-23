#####################
# 0. Basic Infra
# 1. TG + ALB
# * TG
# * ALB
# 2. LT + ASG
# * LT
# * ASG(target_group_arns)
#####################

#
# 0. Basic Infra
#
# 1) default vpc
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc
data "aws_vpc" "default" {
  default = true
}

# 2) default subnet(public subnet)
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/subnets
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

#
# 1. TG + ALB
#
# 1) TG
# * SG
# * TG
# Security Gorup
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group
resource "aws_security_group" "mySG_TG" {
  name        = "mySG_TG"
  description = "Allow 80/tcp inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name = "mySG_TG"
  }
}

resource "aws_vpc_security_group_ingress_rule" "mySG_TG_80" {
  security_group_id = aws_security_group.mySG_TG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80

  tags = {
    Name = "mySG_TG_80"
  }
}

resource "aws_vpc_security_group_egress_rule" "mySG_TG_all" {
  security_group_id = aws_security_group.mySG_TG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"

  tags = {
    Name = "mySG_TG_out"
  }
}

# Target Group
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb_target_group
resource "aws_lb_target_group" "myALB_TG" {
  name     = "myALB-TG"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.default.id
}

#
# 2) ALB
#

# * ALB
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb
resource "aws_lb" "myALB" {
  name               = "myALB"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.mySG_TG.id]
  subnets            = data.aws_subnets.default.ids
}

# * ALB Listener
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb_listener
resource "aws_lb_listener" "myALB_listener" {
  load_balancer_arn = aws_lb.myALB.arn
  port              = "${var.http_port}"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.myALB_TG.arn
  }
}

# * Application LoadBalancer

# 2. LT + ASG
# * LT
#   -SG
#   -LT
# * ASG(target_group_arns)

# AMI: Amazon 2023 AMI
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance
data "aws_ami" "amazon2023AMI" {
  most_recent = true

  filter {
    name   = "name"
    values = ["al2023-ami-2023.12.*.0-kernel-6.18-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["137112412989"]
}

# Launch Template
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/launch_template
resource "aws_launch_template" "myLT" {
  name = "myLT"
  image_id = data.aws_ami.amazon2023AMI.id
  instance_type = "t2.micro"
  key_name = "mykeypair"
  vpc_security_group_ids = [aws_security_group.mySG_TG.id]
  user_data = filebase64("user_data.sh")
  
}

# autoscaling group
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/autoscaling_group
# (주의) target_group_arns
# (주의) depends_on

resource "aws_autoscaling_group" "myASG" {
  name                      = "myASG"
  max_size                  = var.myASG_max
  min_size                  = var.myASG_min
  health_check_type         = "ELB"
  vpc_zone_identifier       = data.aws_subnets.default.ids

  target_group_arns = [aws_lb_target_group.myALB_TG.arn]
  depends_on = [aws_lb_target_group.myALB_TG]

  launch_template {
    id      = aws_launch_template.myLT.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "myASG"
    propagate_at_launch = true
  }
}
