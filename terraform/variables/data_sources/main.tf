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

# STEP 1: Read the existing EC2 instance that you created manually
data "aws_instance" "old" {
  instance_id = "i-0651396aab77ca81c"
}

# STEP 2: Create a new VPC
resource "aws_vpc" "new" {
  cidr_block = "10.80.0.0/16"

  tags = {
    Name = "DataSource-VPC"
  }
}

# STEP 3: Create a subnet inside the new VPC
resource "aws_subnet" "new" {
  vpc_id     = aws_vpc.new.id
  cidr_block = "10.80.1.0/24"

  tags = {
    Name = "DataSource-Subnet"
  }
}

# STEP 4: Create a new EC2 using the old EC2's AMI, inside the new subnet
resource "aws_instance" "new" {
  ami           = data.aws_instance.old.ami
  instance_type = "t3.small"
  subnet_id     = aws_subnet.new.id

  tags = {
    Name = "DataSource-New-EC2"
  }
}

output "old_ami" {
  value = data.aws_instance.old.ami
}

output "new_instance_id" {
  value = aws_instance.new.id
}