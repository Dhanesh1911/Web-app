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

locals {
  project = "learn"
  name    = "${local.project}-${var.env}"

  common_tags = {
    Project = local.project
    Env     = var.env
  }
}

resource "aws_s3_bucket" "demo" {
  bucket = "my-${local.name}-bucket-8472"
  tags   = local.common_tags
}

resource "aws_vpc" "demo" {
  cidr_block = "10.80.0.0/16"

  tags = merge(local.common_tags, {
    Name = "${local.name}-vpc"
  })
}

output "bucket_name" {
  value = aws_s3_bucket.demo.bucket
}

output "vpc_name" {
  value = aws_vpc.demo.tags["Name"]
}