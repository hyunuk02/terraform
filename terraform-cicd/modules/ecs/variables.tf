variable "name_prefix" {
  description = "리소스 이름 접두어"
  type        = string
}

variable "aws_region" {
  description = "AWS 리전"
  type        = string
}

variable "image_uri" {
  description = "ECS 태스크가 실행할 컨테이너 이미지 URI"
  type        = string
}

variable "execution_role_arn" {
  description = "ECS 태스크 실행 역할 ARN"
  type        = string
}

variable "public_subnet_ids" {
  description = "Fargate 태스크가 배치될 퍼블릭 서브넷 ID 목록"
  type        = list(string)
}

variable "task_security_group_id" {
  description = "Fargate 태스크 보안 그룹 ID"
  type        = string
}

variable "target_group_arn" {
  description = "ALB 대상 그룹 ARN"
  type        = string
}

variable "desired_count" {
  description = "실행할 Fargate 태스크 수"
  type        = number
  default     = 1
}

