
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "elastic_ip" {
  description = "Elastic IP address"
  value       = aws_eip.web.public_ip
}

output "application_url" {
  description = "Application URL"
  value       = "http://${aws_eip.web.public_ip}"
}
