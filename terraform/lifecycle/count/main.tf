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
  count      = 2
  cidr_block = "10.${count.index}.0.0/16"

  tags = {
    Name = "terra-VPC-${count.index + 1}"
  }
}

output "vpc_ids" {
  description = "IDs of the created VPCs"
  value       = aws_vpc.demo[*].id
}

output "vpc_names" {
  description = "Names of the created VPCs"
  value       = [for vpc in aws_vpc.demo : vpc.tags["Name"]]
}