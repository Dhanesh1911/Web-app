terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "vpc_count" {
  type    = number
  default = 2
}

variable "enable_dns" {
  type    = bool
  default = true
}

variable "bucket_names" {
  type    = set(string)
  default = ["my-learn-var-8472-a", "my-learn-var-8472-b"]
}

variable "vpc_cidrs" {
  type = map(string)
  default = {
    dev  = "10.0.0.0/16"
    test = "10.1.0.0/16"
  }
}

provider "aws" {
  region = var.region
}

resource "aws_vpc" "counted" {
  count                = var.vpc_count
  cidr_block           = "10.${count.index + 10}.0.0/16"
  enable_dns_hostnames = var.enable_dns

  tags = {
    Name = "Var-VPC-${count.index}"
  }
}

resource "aws_vpc" "mapped" {
  for_each   = var.vpc_cidrs
  cidr_block = each.value

  tags = {
    Name = "Var-VPC-${each.key}"
  }
}

resource "aws_s3_bucket" "demo" {
  for_each = var.bucket_names
  bucket   = each.value
}