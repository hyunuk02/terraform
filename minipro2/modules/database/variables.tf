variable "private_subnet_ids" {
  description = "DB subnet group에 넣을 프라이빗 서브넷 ID"
  type        = map(string)
}

variable "database_security_group_id" {
  description = "DB 보안 그룹 ID"
  type        = string
}

variable "db_password" {
  description = "Aurora master password"
  type        = string
  sensitive   = true
}
