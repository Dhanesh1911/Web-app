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

resource "aws_vpc" "first" {
  cidr_block = var.cidrs[0]

  tags = {
    Name = "List-VPC-first-${var.azs[0]}"
  }
}

resource "aws_vpc" "second" {
  cidr_block = var.cidrs[1]

  tags = {
    Name = "List-VPC-second-${var.azs[1]}"
  }
}

resource "aws_vpc" "all" {
  count      = length(var.cidrs)
  cidr_block = var.cidrs[count.index]

  tags = {
    Name = "List-VPC-all-${count.index}"
  }
}