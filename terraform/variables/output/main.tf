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

resource "aws_s3_bucket" "demo" {
  bucket = "my-learn-output-8472"
}

resource "aws_vpc" "demo" {
  cidr_block = "10.80.0.0/16"

  tags = {
    Name = "Output-VPC"
  }
}

resource "aws_instance" "demo" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.small"

  tags = {
    Name = "Output-EC2"
  }
}