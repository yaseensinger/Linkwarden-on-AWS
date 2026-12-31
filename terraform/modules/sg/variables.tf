variable "vpc_id" {
  description = "VPC where the security groups are created"
  type        = string
}
variable "project_name" {
  description = "Name used to identify project security groups"
  type        = string
}
variable "web_port" {
  description = "Container port allowed from the ALB to web ECS tasks"
  type        = number
}