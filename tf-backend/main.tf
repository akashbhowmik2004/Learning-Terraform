terraform {
  backend "s3" {
    bucket = "mytestbucket-12345-abcdef"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-1"
}

# Create a VPC
resource "aws_instance" "myserver" {
  ami           = "ami-02f853b31ccb5871f"
  instance_type = "t3.micro"

  tags = {
    Name = "MyServer"
  }
}
