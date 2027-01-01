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

  validation {
    condition     = length(trimspace(var.certificate_arn)) > 0
    error_message = "A non-empty ACM certificate ARN is required for the HTTPS listener."
  }
}

variable "auth_secret_arn" {
  description = "ARN of the Secrets Manager secret containing AUTH_SECRET"
  type        = string

  validation {
    condition     = length(trimspace(var.auth_secret_arn)) > 0
    error_message = "A Secrets Manager ARN for AUTH_SECRET is required."
  }
}

variable "auth_url" {
  description = "Public HTTPS URL used by the application for authentication callbacks"
  type        = string

  validation {
    condition     = startswith(var.auth_url, "https://")
    error_message = "auth_url must be an HTTPS URL."
  }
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