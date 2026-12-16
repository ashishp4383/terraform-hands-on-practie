
# Key Pair

resource "aws_key_pair" "self_auto_key_pair" {
  key_name   = var.key_pair_name
  public_key = file(var.public_key_path)
}


# Default VPC

resource "aws_default_vpc" "default" {
}


# Security Group

resource "aws_security_group" "self_security_group" {
  name        = var.security_group_name
  description = var.security_group_description
  vpc_id      = aws_default_vpc.default.id
}


# HTTP Inbound Rule

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.self_security_group.id
  cidr_ipv4         = var.allowed_cidr
  from_port         = var.http_port
  ip_protocol       = "tcp"
  to_port           = var.http_port
}


# SSH Inbound Rule

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.self_security_group.id
  cidr_ipv4         = var.allowed_cidr
  from_port         = var.ssh_port
  ip_protocol       = "tcp"
  to_port           = var.ssh_port
}


# Outbound Rule

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.self_security_group.id
  cidr_ipv4         = var.allowed_cidr
  ip_protocol       = "-1"
}


# EC2 Instance

resource "aws_instance" "self-auto-instance" {

  ami           = var.ami_id
  instance_type = var.instance_type

  key_name = aws_key_pair.self_auto_key_pair.key_name

  vpc_security_group_ids = [
    aws_security_group.self_security_group.id
  ]

  root_block_device {
    volume_size = var.ec2_instance_volume_size
    volume_type = var.ec2_instance_volume_type
  }

  tags = {
    Name = var.ec2_instance_name
  }
}


# EC2 Instance State

resource "aws_ec2_instance_state" "my_instance_state" {
  instance_id = aws_instance.self-auto-instance.id
  state       = var.ec2_instance_state
}
