variable "name_prefix" {
  description = "리소스 이름 접두어"
  type        = string
}

variable "vpc_id" {
  description = "대상 그룹이 사용할 VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "ALB가 사용할 퍼블릭 서브넷 ID 목록"
  type        = list(string)
}

variable "security_group_id" {
  description = "ALB 보안 그룹 ID"
  type        = string
}

