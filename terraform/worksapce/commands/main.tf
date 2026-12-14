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

resource "aws_s3_bucket" "demo" {
  bucket = "my-learn-commands-8472"
}

resource "aws_vpc" "demo"{
  cidr_block = "10.90.0.0/16"

  tags = {
    Name = "Commands-VPC"
  }
}