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

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_security_group" "ssh" {
  name        = "provisioner-ssh"
  description = "Allow SSH"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t3.micro"
  key_name               = "key"
  vpc_security_group_ids = [aws_security_group.ssh.id]

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("/home/monisha/Downloads/key.pem")
    host        = self.public_ip
  }

  provisioner "file" {
    source      = "hello.txt"
    destination = "/home/ec2-user/hello.txt"
  }

  provisioner "remote-exec" {
    inline = [
      "echo hello-from-terraform > /tmp/test.txt",
      "cat /home/ec2-user/hello.txt"
    ]
  }

  provisioner "local-exec" {
    command = "echo ${self.public_ip} > ip.txt"
  }
}

output "public_ip" {
  value = aws_instance.web.public_ip
}