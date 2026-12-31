output "app_repository_url" {
  description = "ECR repository URL for the web application"
  value       = aws_ecr_repository.app.repository_url
}

output "worker_repository_url" {
  description = "ECR repository URL for the worker"
  value       = aws_ecr_repository.worker.repository_url
}

