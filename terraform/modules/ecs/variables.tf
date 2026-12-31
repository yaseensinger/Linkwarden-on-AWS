variable "project_name" {
  description = "Name used for ECS cluster and task resources"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket mounted through the application storage integration"
  type        = string
}

variable "aws_region" {
  description = "AWS region used for ECS logs and application configuration"
  type        = string
}

variable "database_url_secret_arn" {
  description = "ARN of the Secrets Manager value containing the database URL"
  type        = string
}

variable "web_security_group_id" {
  description = "Security group for web ECS tasks"
  type        = string
}

variable "worker_security_group_id" {
  description = "Security group for worker ECS tasks"
  type        = string
}

variable "web_target_group_arn" {
  description = "ARN of the ALB target group for web ECS tasks"
  type        = string
}

variable "ecs_execution_role_arn" {
  description = "ARN of the ECS task execution role"
  type        = string
}
variable "web_task_role_arn" {
  description = "ARN of the IAM role assumed by web tasks"
  type        = string
}
variable "web_image" {
  description = "Full web container image URI"
  type        = string
}
variable "web_port" {
  description = "Port exposed by the web container"
  type        = number
}

variable "worker_image" {
  description = "Full worker container image URI"
  type        = string
}
variable "worker_port" {
  description = "Port associated with the worker container, if used"
  type        = number
}
variable "worker_task_role_arn" {
  description = "ARN of the IAM role assumed by worker tasks"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs used for ECS tasks"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "Public subnet IDs, reserved for public-facing resources"
  type        = list(string)
}

variable "log_retention_days" {
  description = "Number of days to retain ECS application logs"
  type        = number
  default     = 30
}
