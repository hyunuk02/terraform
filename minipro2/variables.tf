variable "region" {
  description = "AWS 리전"
  type        = string
  default     = "ap-northeast-2"
}

variable "vpc_cidr" {
  description = "VPC의 IPv4 주소 범위"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "퍼블릭 서브넷 설정"
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
}

variable "private_subnets" {
  description = "프라이빗 서브넷 설정"
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
}

variable "db_password" {
  description = "Aurora master password"
  type        = string
  sensitive   = true
}
