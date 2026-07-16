terraform {
  required_providers {
    aws = {
      version = ">= 2.7.0"
      source  = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

# 1. Added the missing closing brace at the end of this block
resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "main"
  }
}

# 2. Added the missing EC2 instance that your EIP references
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0" # Replace with a valid AMI ID for ap-south-1
  instance_type = "t2.micro"

  tags = {
    Name = "web-server"
  }
}

resource "aws_eip" "lb" {
  instance = aws_instance.web.id
  domain   = "vpc"
}
