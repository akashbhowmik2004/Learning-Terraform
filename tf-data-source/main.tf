terraform {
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

# Get availability zones in the region
data "aws_availability_zones" "available" {
  state = "available"
}

output "availability_zones" {
  value = data.aws_availability_zones.available.names
}

# Get caller identity information
data "aws_caller_identity" "current" {}
output "caller_identity" {
  value = data.aws_caller_identity.current
}

# Get VPC information
data "aws_vpc" "myvpc" {
  tags = {
    Name = "my-vpc"
  }
}
output "vpc_id" {
  value = data.aws_vpc.myvpc
}

# Get Subnet information
data "aws_subnet" "public_subnet" {
  tags = {
    Name = "public-subnet"
  }
}
output "public_subnet_id" {
  value = data.aws_subnet.public_subnet.id
}

# Get Subnet information
data "aws_subnet" "private_subnet" {
  tags = {
    Name = "private-subnet"
  }
}
output "private_subnet_id" {
  value = data.aws_subnet.private_subnet
}

# Get Security Group information
data "aws_security_group" "my_sg" {
  tags = {
    Name = "my-security-group"
  }
}
output "security_group_id" {
  value = data.aws_security_group.my_sg
}

# Create an EC2 instance
resource "aws_instance" "my_instance" {
  ami           = "ami-0cd977c8141478382" # Ubuntu AMI
  instance_type = "t3.micro"
  subnet_id     = data.aws_subnet.public_subnet.id
  security_groups = [data.aws_security_group.my_sg.id]

  tags = {
    Name = "my-instance"
  }
}