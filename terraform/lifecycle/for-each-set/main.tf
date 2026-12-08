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

resource "aws_vpc" "demo" {
  for_each   = toset(["dev", "qa", "prod"])
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "VPC-${each.key}"
  }
}

output "vpc_ids" {
  value = { for k, v in aws_vpc.demo : k => v.id }
}