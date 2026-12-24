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

# Get latest Amazon Linux 2023 AMI
data "aws_ssm_parameter" "ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# Create 2 EC2 instances
resource "aws_instance" "web" {
  count         = 5
  ami           = data.aws_ssm_parameter.ami.value
  instance_type = "t3.small"
  key_name      = "key"

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }

  tags = {
    Name        = "Terraform-EC2-Node-${count.index + 1}"
    Environment = "Dev"
  }
}

# Outputs
output "instance_ids" {
  value = aws_instance.web[*].id
}

output "public_ips" {
  value = aws_instance.web[*].public_ip
}

output "instance_types" {
  value = aws_instance.web[*].instance_type
}
