variable "key_name" {
  description = "Name of an existing EC2 key pair in the selected AWS region."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.key_name)) > 0
    error_message = "key_name must be the name of an existing EC2 key pair."
  }
}

variable "subnet_id" {
  description = "ID of an existing subnet in the selected VPC."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^subnet-[0-9a-f]+$", var.subnet_id))
    error_message = "subnet_id must be a valid subnet ID."
  }
}

variable "vpc_security_group_ids" {
  description = "One or more existing security group IDs attached to the EC2 instance."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.vpc_security_group_ids) > 0 && alltrue([for id in var.vpc_security_group_ids : can(regex("^sg-[0-9a-f]+$", id))])
    error_message = "Provide at least one valid security group ID."
  }
}

variable "instance_type" {
  description = "EC2 instance type for the WordPress host."
  type        = string
  default     = "t3.micro"
}

variable "associate_public_ip_address" {
  description = "Whether to assign a public IPv4 address. Set false when using private networking."
  type        = bool
  default     = false
}
