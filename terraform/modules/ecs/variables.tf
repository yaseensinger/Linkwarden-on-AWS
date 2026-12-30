variable "project_name" {

}

variable "s3_bucket_name" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "database_url_secret_arn" {
  type = string
}

variable "web_security_group_id" {
  type = string
}

variable "web_target_group_arn" {
  type = string
}

variable "ecs_execution_role_arn" {

}
variable "web_task_role_arn" {

}
variable "web_image" {

}
variable "web_port" {

}

variable "worker_image" {

}
variable "worker_port" {

}
variable "worker_task_role_arn" {

}

variable "private_subnet_ids" {

}

variable "public_subnet_ids" {

}
