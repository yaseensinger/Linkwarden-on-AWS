
output "web_task_role_arn" {
  description = "ARN of the web task role"
  value       = aws_iam_role.web_task_role.arn
}

output "worker_task_role_arn" {

  description = "ARN of the worker task role"
  value       = aws_iam_role.worker_task_role.arn

}


output "ecs_execution_role_arn" {

  description = "ARN of the ECS execution role"
  value       = aws_iam_role.ecs_execution_role.arn

}

