output "alb_dns_name" {
  description = "웹 접속에 사용할 ALB DNS 이름"
  value       = aws_lb.this.dns_name
}
