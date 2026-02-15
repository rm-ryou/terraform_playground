provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_instance" "main" {
  ami           = "ami-070d2b24928913a49"
  instance_type = "t2.micro"

  tags = {
    Name = "terraform-example"
  }
}
