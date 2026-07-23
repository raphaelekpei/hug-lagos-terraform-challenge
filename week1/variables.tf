variable "aws_region" {
  description = "AWS region to deploy resources into."
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the public subnet."
  type        = string
}

variable "project_name" {
  description = "Name prefix applied to all resources, used for tagging."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the custom VPC."
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the web server."
  type        = string
}

variable "full_name" {
  description = "Full name (Firstname Lastname) displayed on the web page."
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to SSH into the instance. Restrict this to your own IP (e.g. 203.0.113.10/32) instead of leaving it open to the world."
  type        = string
}
