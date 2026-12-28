output "frontend_public_ip" {
  description = "Public IP of the frontend and bastion host"
  value       = aws_instance.frontend.public_ip
}

output "frontend_private_ip" {
  description = "Private IP of the frontend"
  value       = aws_instance.frontend.private_ip
}

output "backend_private_ip" {
  description = "Private IP of Redis and Worker instance"
  value       = aws_instance.backend.private_ip
}

output "database_private_ip" {
  description = "Private IP of PostgreSQL instance"
  value       = aws_instance.database.private_ip
}

output "vote_url" {
  value = "http://${aws_instance.frontend.public_ip}:8080"
}

output "result_url" {
  value = "http://${aws_instance.frontend.public_ip}:8081"
}