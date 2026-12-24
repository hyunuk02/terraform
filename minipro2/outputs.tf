output "alb_dns_name" {
  description = "웹사이트에 접속할 ALB 주소"
  value       = module.web.alb_dns_name
}

output "aurora_writer_endpoint" {
  description = "애플리케이션용 Aurora writer 주소"
  value       = module.database.cluster_endpoint
}

output "aurora_reader_endpoint" {
  description = "조회용 Aurora reader 주소"
  value       = module.database.reader_endpoint
}
