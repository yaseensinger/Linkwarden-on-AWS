output "web_security_group_id" {
  description = "The ID of the API security group"
  value       = aws_security_group.api-sg.id
}
output "alb_security_group_id" {
  description = "The ID of the ALB security group"
  value       = aws_security_group.alb-sg.id
}

output "database-sg-ids" {
  description = "value"
  value       = aws_security_group.database-sg.id
}

