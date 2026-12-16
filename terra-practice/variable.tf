
# Key Pair Variables

variable "key_pair_name" {
  description = "AWS EC2 Key Pair Name"
  type        = string
  default     = "self-auto-key"
}

variable "public_key_path" {
  description = "Path of public key file"
  type        = string
  default     = "self-auto-key.pub"
}


# Security Group Variables

variable "security_group_name" {
  description = "AWS Security Group Name"
  type        = string
  default     = "self_auto_security_group"
}

variable "security_group_description" {
  description = "Security Group Description"
  type        = string
  default     = "Allow TLS inbound traffic and all outbound traffic"
}

variable "allowed_cidr" {
  description = "Allowed IPv4 CIDR"
  type        = string
  default     = "0.0.0.0/0"
}


# HTTP Variables

variable "http_port" {
  description = "HTTP Port"
  type        = number
  default     = 80
}


# SSH Variables

variable "ssh_port" {
  description = "SSH Port"
  type        = number
  default     = 22
}


# EC2 Instance Variables

variable "ami_id" {
  description = "AWS EC2 AMI ID"
  type        = string
  default     = "ami-03db9d0d2480429f1"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t3.micro"
}

variable "ec2_instance_name" {
  description = "EC2 Instance Name"
  type        = string
  default     = "avi-server"
}


# EBS Variables

variable "ec2_instance_volume_size" {
  description = "EC2 Root Volume Size"
  type        = number
  default     = 10
}

variable "ec2_instance_volume_type" {
  description = "EC2 Root Volume Type"
  type        = string
  default     = "gp3"
}


# EC2 Instance State

variable "ec2_instance_state" {
  description = "EC2 Instance State"
  type        = string
  default     = "running"
}
