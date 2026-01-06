output "application_url" {
  value = aws_lb.public_alb.dns_name
}
