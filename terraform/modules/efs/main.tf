resource "aws_efs_file_system" "main" {



    tags = {
    Name = "${var.project_name}-efs"
  }
}
  