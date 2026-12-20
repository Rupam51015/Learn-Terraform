# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  subnet_id     = "subnet-6019c81628beab962"
  vpc_security_group_ids = [
    "sg-5914912d39bc701c5"
  ]

  tags = {
    Name = "xfusion-ec2"
  }
}

# Provision Elastic IP
resource "aws_eip" "ec2_eip" {
  instance = aws_instance.ec2.id
  domain = "vpc"
  tags = {
    Name = "xfusion-ec2-eip"
  }
}