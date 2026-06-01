provider "aws" {
  region = "us-east-2"
}
resource "aws_vpc" "main_vpc" {
  cidr_block = "10.0.0.0/16"
tags = {
    Name = "Terraform-Main-VPC"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "Terraform-Public-Subnet"
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id     = aws_vpc.main_vpc.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "Terraform-Private-Subnet"
  }
}

resource "aws_eip" "nat_eip" {
  domain = "vpc"
	
  tags = {
    Name = "Terraform-NAT-EIP"
  }
}

resource "aws_nat_gateway" "main_nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet.id
		
  tags = {
    Name = "Terraform-Main-NAT"
  }
}

resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.main_vpc.id
	
  route {
	    cidr_block     = "0.0.0.0/0"
	    nat_gateway_id = aws_nat_gateway.main_nat.id
  }
	
  tags = {
    Name = "Terraform-Private-Route-Table"
  }
}

resource "aws_route_table_association" "private_subnet_association" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_route_table.id
}

resource "aws_internet_gateway" "main_igw" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = "Terraform-Main-IGW"
  }
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.main_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main_igw.id
  }

  tags = {
    Name = "Terraform-Public-Route-Table"
  }
}

resource "aws_route_table_association" "public_subnet_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route_table.id
}

resource "aws_security_group" "public_sg" {
  name        = "public-security-group"
  description = "Allow SSH access"
  vpc_id      = aws_vpc.main_vpc.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["217.217.112.160/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-Public-SG"
  }
}

resource "aws_security_group" "private_sg" {
  name        = "private-security-group"
  description = "Allow SSH from public security group"
  vpc_id      = aws_vpc.main_vpc.id

  ingress {
    description     = "SSH from public subnet/bastion"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.public_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-Private-SG"
  }
}

resource "aws_instance" "public_ec2" {

  ami           = "ami-0d1b5a8c13042c939"
  instance_type = "t3.micro"

  subnet_id = aws_subnet.public_subnet.id

  vpc_security_group_ids = [
    aws_security_group.public_sg.id
  ]

  associate_public_ip_address = true

key_name = "terraform-lab-key-new"

  tags = {
    Name = "Terraform-Public-EC2"
  }
}


resource "aws_instance" "private_ec2" {
  ami           = "ami-0d1b5a8c13042c939"
  instance_type = "t3.micro"

  subnet_id = aws_subnet.private_subnet.id

  vpc_security_group_ids = [
    aws_security_group.private_sg.id
  ]

  associate_public_ip_address = false

  key_name = "terraform-lab-key-new"

  tags = {
    Name = "Terraform-Private-EC2"
  }
}











