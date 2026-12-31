output "web_security_group_id" {
  description = "The ID of the web ECS security group"
  value       = aws_security_group.web-sg.id
}
output "alb_security_group_id" {
  description = "The ID of the ALB security group"
  value       = aws_security_group.alb-sg.id
}

output "worker_security_group_id" {
  description = "The ID of the worker ECS security group"
  value       = aws_security_group.worker-sg.id
}

output "database_security_group_id" {
  description = "The ID of the database security group"
  value       = aws_security_group.database-sg.id
}

