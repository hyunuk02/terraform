variable "vpc_id" {
  description = "ALB 대상 그룹을 만들 VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "ALB를 배치할 퍼블릭 서브넷 ID"
  type        = map(string)
}

variable "private_subnet_ids" {
  description = "웹 인스턴스를 배치할 프라이빗 서브넷 ID"
  type        = map(string)
}

variable "alb_security_group_id" {
  description = "ALB 보안 그룹 ID"
  type        = string
}

variable "web_security_group_id" {
  description = "웹 인스턴스 보안 그룹 ID"
  type        = string
}
