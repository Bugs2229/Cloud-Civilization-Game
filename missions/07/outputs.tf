output "website_url" {
  value = format("http://%s", aws_lb.web.dns_name)
}
output "vpc_id" {
  value = aws_vpc.colony.id
}
output "autoscaling_group" {
  value = aws_autoscaling_group.web.name
}
output "database_endpoint" {
  value = aws_db_instance.records.address
}
output "database_secret_arn" {
  description = "Reference only, not the password value"
  value       = aws_db_instance.records.master_user_secret[0].secret_arn
}
