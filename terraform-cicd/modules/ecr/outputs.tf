output "repository_name" {
  description = "ECR 저장소 이름"
  value       = aws_ecr_repository.this.name
}

output "repository_url" {
  description = "Docker 이미지 push/pull에 사용할 ECR 주소"
  value       = aws_ecr_repository.this.repository_url
}

output "repository_arn" {
  description = "ECR 저장소 ARN"
  value       = aws_ecr_repository.this.arn
}

