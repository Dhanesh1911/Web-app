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

module "dev_bucket" {
  source      = "./s3-bucket"
  bucket_name = "my-learn-module-dev-8472"
  env         = "dev"
}

module "prod_bucket" {
  source      = "./s3-bucket"
  bucket_name = "my-learn-module-prod-8472"
  env         = "prod"
}

output "dev_arn" {
  value = module.dev_bucket.bucket_arn
}

output "prod_arn" {
  value = module.prod_bucket.bucket_arn
}