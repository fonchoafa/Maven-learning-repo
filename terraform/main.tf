terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_security_group" "maven_ssh_sg" {
  name        = "maven-learning-ssh-sg"
  description = "Allow SSH and Spring Boot inbound traffic"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_cidr_blocks
  }

  ingress {
    description = "Spring Boot app access"
    from_port   = var.app_port
    to_port     = var.app_port
    protocol    = "tcp"
    cidr_blocks = var.app_cidr_blocks
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "maven_app_server" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.maven_ssh_sg.id]

  tags = {
    Name    = var.instance_name
    Project = var.project_name
  }
}

output "instance_public_ip" {
  value = aws_instance.maven_app_server.public_ip
}

output "ssh_command" {
  value = "ssh -i \"afa-key-pair.pem\" ec2-user@${aws_instance.maven_app_server.public_ip}"
}