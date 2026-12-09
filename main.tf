terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
  }
}

provider "aws" {
  region = "eu-west-3"
}

#Creating bucket
resource "random_id" "ID" {
  byte_length = 6
}

resource "aws_s3_bucket" "s3_bucket" {
    bucket = "demo-abc-${random_id.ID.hex}"
    force_destroy = true
}

#Enable public access
resource "aws_s3_bucket_public_access_block" "example" {
  bucket = aws_s3_bucket.s3_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Add bucket policy
resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.s3_bucket.bucket
  policy = jsonencode(
    {
    Version = "2012-10-17",
    Statement = [
        {
            Sid = "PublicReadGetObject",
            Effect = "Allow",
            Principal = "*",
            Action = "s3:GetObject",
            Resource = "arn:aws:s3:::${aws_s3_bucket.s3_bucket.bucket}/*"
        }
    ]
}
  )
}

#Website configuration
resource "aws_s3_bucket_website_configuration" "myweb_configuration" {
  bucket = aws_s3_bucket.s3_bucket.bucket

  index_document {
    suffix = "index.html"
  }
}

#Uploading files to bucket
resource "aws_s3_object" "index_html_file" {
  bucket = aws_s3_bucket.s3_bucket.bucket
  source = "./index.html"
  key = "index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "css_file" {
  bucket = aws_s3_bucket.s3_bucket.bucket
  source = "./style.css"
  key = "style.css"
  content_type = "text/css"
}

output "url" {
  value = "http://${aws_s3_bucket_website_configuration.myweb_configuration.website_endpoint}" 
}