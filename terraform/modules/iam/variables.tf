variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "database_url_secret_arn" {
  description = "ARN of the Secrets Manager secret containing the full DATABASE_URL"
  type        = string
}
