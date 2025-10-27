terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" 
}

resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow port 8000 (app) and 22 (SSH)"

  ingress {
    description = "Django App (port 8000)"
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] 
  }

  ingress {
        description = "HTTP Web (port 80)"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"] 
  }

  ingress {
    description = "SSH from anywhere"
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



resource "aws_instance" "web_server" {
  ami           = "ami-0c7217cdde317cfec"
  instance_type = "t2.micro" 
  key_name        = "hello-world-kp"
  security_groups = [aws_security_group.web_sg.name] 
  user_data = templatefile("${path.module}/user_data.sh", { docker_image_name = "omarhasib/hello-world:v4" }) 

  tags = {
    Name = "HelloWorldApp-NH"
  }
}

output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.web_server.public_ip
}
