
variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where EC2 will be deployed"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID for EC2"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for EC2"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}
variable "ssh_allowed_cidr" {
  description = "Your public IP address in CIDR notation for SSH access"
  type        = string
}
variable "instance_profile_name" {
  description = "IAM instance profile attached to EC2"
  type        = string
}