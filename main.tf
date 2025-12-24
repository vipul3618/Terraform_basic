terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.21.0"
    }
  }
}

provider "aws" {
        region     = "ap-south-1"
        access_key = ""
        secret_key = ""

}

#Key-pair Value
resource "aws_key_pair" "my_key" {
	key_name   = "terraform_key"
	public_key = file("terraform-key.pub")
 
 tags = {
    Name = "my-key"
 }
}

resource "aws_instance" "my_instance" {
	ami             = "ami-02b8269d5e85954ef"
	instance_type   = "t2.micro"
	key_name	= aws_key_pair.my_key.key_name
        subnet_id       = aws_subnet.public_subnet.id
	security_groups = [aws_security_group.my_sg.id]
	
 tags = {
    Name = "my_ec2_instance"
  }
}
