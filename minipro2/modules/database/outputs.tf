output "cluster_endpoint" {
  description = "애플리케이션에서 사용할 Aurora writer endpoint"
  value       = aws_rds_cluster.this.endpoint
}

output "reader_endpoint" {
  description = "Aurora reader endpoint"
  value       = aws_rds_cluster.this.reader_endpoint
}
