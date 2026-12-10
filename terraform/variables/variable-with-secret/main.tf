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
  bucket = var.bucket_name

  tags = {
    Secret = var.db_password
  }
}

output "password_output" {
  value     = var.db_password
  sensitive = true
}