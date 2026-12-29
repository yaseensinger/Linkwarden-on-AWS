resource "aws_s3_bucket" "linkwarden_files" {

  bucket = var.project_name

  tags = {
    Name = "${var.project_name}-files"
  }
}