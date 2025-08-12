provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "my_ec2" {
  ami           = "ami-020cba7c55df1f615" # Amazon Linux 2023 in us-east-1 (update if needed)
  instance_type = "t2.micro"
  key_name      = "Rk" # This must match the AWS key pair name (without .pem extension)

  tags = {
    Name = "MyEC2Instance"
  }
}

