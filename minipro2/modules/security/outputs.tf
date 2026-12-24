output "alb_security_group_id" {
  description = "ALB 보안 그룹 ID"
  value       = aws_security_group.alb.id
}

output "web_security_group_id" {
  description = "웹 서버 보안 그룹 ID"
  value       = aws_security_group.web.id
}

output "database_security_group_id" {
  description = "DB 보안 그룹 ID"
  value       = aws_security_group.database.id
}
