terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "my_server" {
  ami           = "ami-0b536f690ea18620e"
  instance_type = "t2.micro"

  tags = {
    Name = "MyFirstTerraformServer"
  }
}
