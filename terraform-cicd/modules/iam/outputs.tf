output "ecs_task_execution_role_arn" {
  description = "ECS 태스크 실행 역할 ARN"
  value       = aws_iam_role.ecs_task_execution.arn
}

