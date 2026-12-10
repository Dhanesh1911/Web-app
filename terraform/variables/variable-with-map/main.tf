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

resource "aws_vpc" "dev" {
  cidr_block = var.vpc_cidrs["dev"]

  tags = {
    Name = "Map-VPC-dev"
  }
}

resource "aws_vpc" "prod" {
  cidr_block = var.vpc_cidrs["prod"]

  tags = {
    Name = "Map-VPC-prod"
  }
}

output "dev_instance_type" {
  value = var.instance_types["dev"]
}

output "prod_instance_type" {
  value = var.instance_types["prod"]
}