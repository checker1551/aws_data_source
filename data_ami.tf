terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.33.0"
    }
       
  }
}

provider "aws" {
  region = "ap-south-1"
}

data "aws_ami" "ami_1" {
    most_recent = true
    owners = [ "amazon" ]
  
}

output "aws_ami" {

    value = data.aws_ami.ami_1.id
  
}