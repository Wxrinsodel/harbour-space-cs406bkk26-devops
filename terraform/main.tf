terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

variable "public_key_path" {
  description = "Path to your local SSH public key (.pub) generated from hw5-key.pem"
  type        = string
  default     = "~/.ssh/hw5-key.pub"
}

resource "aws_key_pair" "hw5" {
  key_name   = "hw5-key-tf"
  public_key = file(var.public_key_path)
}

resource "aws_security_group" "hw5_sg" {
  name        = "hw5-ec2-sg"
  description = "Allow SSH (22) and app traffic (4444)"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Application port"
    from_port   = 4444
    to_port     = 4444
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

resource "aws_instance" "hw5_app" {
  ami                         = "ami-0c493332ee719c860" # Ubuntu Server 24.04 LTS (eu-north-1)
  instance_type               = "t3.micro"
  key_name                    = aws_key_pair.hw5.key_name
  vpc_security_group_ids      = [aws_security_group.hw5_sg.id]
  associate_public_ip_address = true

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name   = "cs406-hw5"
    Cohort = "CS406BKK-2026"
  }
}

output "public_ip" {
  value = aws_instance.hw5_app.public_ip
}
