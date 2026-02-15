resource "aws_instance" "main" {
  ami                    = "ami-070d2b24928913a49"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.main.id]

  user_data = <<-EOF
                  #!/bin/bash
                  echo "Hello, World!" > index.html
                  nohup busybox httpd -f -p 8080 &
                EOF

  user_data_replace_on_change = true

  tags = {
    Name = "terraform-example-webserver"
  }
}

resource "aws_security_group" "main" {

  name = var.security_group_name

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

variable "security_group_name" {
  description = "The name of the security group"
  type        = string
  default     = "terraform-example-instance"
}

output "public_ip" {
  value       = aws_instance.main.public_ip
  description = "The public IP of the Instance"
}
