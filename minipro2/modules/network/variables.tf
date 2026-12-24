variable "region" {
  description = "AWS 리전"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC의 IPv4 주소 범위"
  type        = string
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
