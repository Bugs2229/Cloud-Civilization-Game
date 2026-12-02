output "website_url" {
  value = format("http://%s", aws_instance.web.public_ip)
}
output "vpc_id" {
  value = aws_vpc.colony.id
}
output "instance_id" {
  value = aws_instance.web.id
}
