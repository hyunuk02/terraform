output "vpc_id" {
  description = "실습 VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "실습 퍼블릭 서브넷 ID"
  value       = module.network.public_subnet_ids
}

output "alb_security_group_id" {
  description = "ALB 보안 그룹 ID"
  value       = module.network.alb_security_group_id
}

output "task_security_group_id" {
  description = "ECS 태스크 보안 그룹 ID"
  value       = module.network.task_security_group_id
}

output "ecr_repository_name" {
  description = "ECR 저장소 이름"
  value       = module.ecr.repository_name
}

output "ecr_repository_url" {
  description = "ECR 저장소 URL"
  value       = module.ecr.repository_url
}

output "ecs_task_execution_role_arn" {
  description = "ECS 태스크 실행 역할 ARN"
  value       = module.iam.ecs_task_execution_role_arn
}

output "alb_dns_name" {
  description = "웹 접속에 사용할 ALB DNS 이름"
  value       = module.alb.alb_dns_name
}

output "ecs_cluster_name" {
  description = "ECS 클러스터 이름"
  value       = module.ecs.cluster_name
}

output "ecs_service_name" {
  description = "ECS 서비스 이름"
  value       = module.ecs.service_name
}

output "github_connection_status" {
  description = "GitHub CodeConnections 연결 상태"
  value       = module.pipeline.github_connection_status
}
