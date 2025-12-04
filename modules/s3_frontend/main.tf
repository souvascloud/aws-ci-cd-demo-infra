##############################################
# S3 MODULE - MAIN FILE
# Creates an S3 bucket for hosting Angular frontend.
##############################################

locals {
  bucket_name = "${var.project_name}-frontend-bucket"
}

##############
# CREATE S3 BUCKET
##############
resource "aws_s3_bucket" "frontend" {
  bucket = local.bucket_name

  tags = {
    Name = "${var.project_name}-frontend"
  }
}

##############
# BLOCK PUBLIC ACCESS SETTINGS
##############
resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = false
  block_public_policy     = false
  restrict_public_buckets = false
  ignore_public_acls      = false
}

##############
# ENABLE STATIC WEBSITE HOSTING
##############
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.frontend.bucket

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"
  }
}

