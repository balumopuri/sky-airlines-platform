output "ec2_public_ip" {
  description = "Public IP address of the Sky Airlines EC2 instance"
  value       = aws_instance.app_server.public_ip
}

output "frontend_url" {
  description = "Frontend URL"
  value       = "http://${aws_instance.app_server.public_ip}:3000"
}

output "backend_health_url" {
  description = "Spring Boot Actuator health endpoint"
  value       = "http://${aws_instance.app_server.public_ip}:8080/actuator/health"
}