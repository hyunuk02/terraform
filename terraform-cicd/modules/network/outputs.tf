output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "ALB와 Fargate 태스크에서 사용할 퍼블릭 서브넷 ID"
  value       = aws_subnet.public[*].id
}

output "alb_security_group_id" {
  description = "ALB 보안 그룹 ID"
  value       = aws_security_group.alb.id
}

output "task_security_group_id" {
  description = "ECS 태스크 보안 그룹 ID"
  value       = aws_security_group.task.id
}

