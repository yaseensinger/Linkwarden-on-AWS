variable "project_name" {
  description = "Name used to prefix AWS resources"
  type        = string
  default     = "linkwarden"
}

variable "vpc_cidr" {
  description = "CIDR block for the application VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "bucket_name" {
  description = "Globally unique name for the Linkwarden file bucket"
  type        = string
}

variable "image_tag" {
  description = "Container image tag deployed to ECS"
  type        = string
  default     = "latest"
}

variable "web_port" {
  description = "Port exposed by the web container"
  type        = number
  default     = 3000
}

variable "certificate_arn" {
  description = "ACM certificate ARN for the public HTTPS listener"
  type        = string
  default     = ""
}

variable "aws_region" {
  description = "AWS region for all regional resources"
  type        = string
  default     = "eu-west-2"
}

variable "db_username" {
  description = "PostgreSQL master username"
  type        = string
  sensitive   = true
  default     = "linkwarden"
}

variable "db_name" {
  description = "PostgreSQL database name"
  type        = string
  sensitive   = true
  default     = "linkwarden"
}

variable "worker_port" {
  description = "Worker container port, if the worker exposes one"
  type        = number
  default     = 3001
}