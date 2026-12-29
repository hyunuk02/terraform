variable "aws_region" {
  description = "AWS 실습 리전"
  type        = string
  default     = "ap-northeast-2"
}

variable "name_prefix" {
  description = "Terraform 실습 리소스 이름 접두어"
  type        = string
  default     = "tf-cicd"
}

