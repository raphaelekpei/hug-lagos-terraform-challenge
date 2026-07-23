variable "aws_region" {
  description = "AWS region to deploy resources into."
  type        = string
  default     = "eu-west-1"
}

variable "availability_zone" {
  description = "Availability zone for the public subnet."
  type        = string
  default     = "eu-west-1a"
}

variable "project_name" {
  description = "Name prefix applied to all resources, used for tagging."
  type        = string
  default     = "hug-terraform-challenge"
}

variable "vpc_cidr" {
  description = "CIDR block for the custom VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type for the web server."
  type        = string
  default     = "t2.micro"
}

variable "full_name" {
  description = "Full name (Firstname Lastname) displayed on the web page."
  type        = string
  default     = "Raphael Ekpei"
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to SSH into the instance. Restrict this to your own IP (e.g. 203.0.113.10/32) instead of leaving it open to the world."
  type        = string
  default     = "0.0.0.0/0"
}
