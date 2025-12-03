# AWS Provider configuration
provider "aws" {
  region = var.aws_region # Using a variable for region

  default_tags {
    tags = {
      owner = "userX" # Replace with your user number
    }
  }
}

# Data source to get the latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# EC2 instance using variables
resource "aws_instance" "my_instance" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = var.instance_type

  tags = {
    Name = "userX"
  }
}
resource "aws_instance" "web_server" {

  # AMI (Amazon Machine Image) - Amazon Linux 2023 for us-west-1
  ami = "ami-067ec7f9e54a67559"

  instance_type = "t3.micro"

  tags = {
    Name = "userX"
    Lab = "lab6"
  }
}
