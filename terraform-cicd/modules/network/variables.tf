variable "name_prefix" {
  description = "리소스 이름 접두어"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC IPv4 CIDR"
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "퍼블릭 서브넷 CIDR 두 개"
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]

  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "실습용 ALB를 위해 퍼블릭 서브넷 CIDR 두 개를 지정해야 합니다."
  }
}

