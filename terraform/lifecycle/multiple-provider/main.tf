provider "aws" {
  region = "us-east-1"
}

provider "aws" {
  alias  = "asia"
  region = "ap-south-1"
}

resource "aws_s3_bucket" "virginia_bucket" {
  bucket = "my-learn-virginia-8472"
}

resource "aws_s3_bucket" "mumbai_bucket" {
  provider = aws.asia
  bucket   = "my-learn-mumbai-8472"
}