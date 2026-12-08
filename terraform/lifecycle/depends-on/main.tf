terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_s3_bucket" "first" {
  bucket = "my-learn-depends-8472"
}

resource "aws_vpc" "second" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "Depends-VPC"
  }

  depends_on = [aws_s3_bucket.first]
}

resource "aws_instance" "third" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.small"

  tags = {
    Name = "Depends-EC2"
  }

  depends_on = [aws_vpc.second]
}