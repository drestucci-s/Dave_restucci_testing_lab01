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

# Security Group
resource "aws_security_group" "SCCMTest01" {
  name        = "SCCMTest01-sg"
  description = "Security group for Server 2025"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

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

  tags = {
    Name = "SCCMTest01-sg"
  }
}

# EC2 Instance
resource "aws_instance" "SCCMTest01" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.server_2025.id]

  user_data = file("${path.module}/user_data.sh")

  tags = {
    Name = "server-2025"
  }

  associate_public_ip_address = true
}

# Output
output "instance_public_ip" {
  value       = aws_instance.SCCMTest01.public_ip
  description = "Public IP of EC2 instance"
}

output "instance_id" {
  value       = aws_instance.SCCMTest01.id
  description = "Instance ID"
}
