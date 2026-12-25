
variable "aws_region" {
  description = "AWS region where infrastructure will be created"
  type        = string
  default     = "eu-north-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "project-03"
}

variable "vpc_cidr" {
  description = "CIDR block for the new VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for two public subnets"
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Ubuntu AMI ID for EC2"
  type        = string
}
variable "ssh_allowed_cidr" {
  description = "Public IP allowed to connect through SSH"
  type        = string
}

variable "s3_bucket_name" {
  description = "Globally unique application S3 bucket name"
  type        = string
}

