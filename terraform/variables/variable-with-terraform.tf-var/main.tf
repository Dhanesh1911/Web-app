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
  count      = var.vpc_count
  cidr_block = "10.${count.index + 40}.0.0/16"

  tags = {
    Name = "${var.env_name}-VPC-${count.index}"
  }
}