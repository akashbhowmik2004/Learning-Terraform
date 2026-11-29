terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }

}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-1"
}

resource "random_id" "my_id" {
  byte_length = 8
}

resource "aws_s3_bucket" "my_web_bucket" {
  bucket = "myweb-bucket-${random_id.my_id.hex}"
  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

# Public access block configuration for the S3 bucket
resource "aws_s3_bucket_public_access_block" "my_web_bucket_public_access_block" {
  bucket = aws_s3_bucket.my_web_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "my_web_bucket_policy" {
  bucket = aws_s3_bucket.my_web_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.my_web_bucket.arn}/*"
      }
    ]
  })
}

resource "aws_s3_bucket_website_configuration" "my_web_bucket_website" {
  bucket = aws_s3_bucket.my_web_bucket.id

  index_document {
    suffix = "index.html"
  }
}


resource "aws_s3_object" "index_html" {
  bucket = aws_s3_bucket.my_web_bucket.bucket
  source = "./index.html"
  key    = "index.html"
  content_type = "text/html"
}
resource "aws_s3_object" "index_css" {
  bucket = aws_s3_bucket.my_web_bucket.bucket
  source = "./index.css"
  key    = "index.css"
  content_type = "text/css"
}
resource "aws_s3_object" "index_js" {
  bucket = aws_s3_bucket.my_web_bucket.bucket
  source = "./index.js"
  key    = "index.js"
  content_type = "text/javascript"
}

output "web_url" {
  value = aws_s3_bucket.my_web_bucket.website_endpoint
}