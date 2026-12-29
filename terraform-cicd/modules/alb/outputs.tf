output "target_group_arn" {
  description = "ECS 서비스가 연결될 ALB 대상 그룹 ARN"
  value       = aws_lb_target_group.this.arn
}

output "alb_dns_name" {
  description = "웹 접속에 사용할 ALB DNS 이름"
  value       = aws_lb.this.dns_name
}

output "alb_arn" {
  description = "ALB ARN"
  value       = aws_lb.this.arn
}

