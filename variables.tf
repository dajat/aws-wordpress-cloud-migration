variable "aws_region" {
  description = "AWS region where the VPC, subnet, security group, key pair, and EC2 instance exist."
  type        = string
  default     = "us-east-1"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair in aws_region."
  type        = string
  nullable    = false
}

variable "subnet_id" {
  description = "ID of an existing subnet in the selected VPC."
  type        = string
  nullable    = false
}

variable "vpc_security_group_ids" {
  description = "One or more existing security group IDs for the EC2 instance."
  type        = list(string)
  nullable    = false
}

variable "instance_type" {
  description = "EC2 instance type for the WordPress host."
  type        = string
  default     = "t3.micro"
}

variable "associate_public_ip_address" {
  description = "Whether to assign a public IPv4 address. Prefer private access through SSM or a bastion."
  type        = bool
  default     = false
}
