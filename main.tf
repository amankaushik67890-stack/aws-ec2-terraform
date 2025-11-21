provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "ec2_demo" {
  ami           = "ami-0e1d30f2c40c4c701"
  instance_type = "t2.micro"
  count         = 5

  tags = {
    Name = "terraform-ec2-instance-${count.index + 1}"
  }
}
