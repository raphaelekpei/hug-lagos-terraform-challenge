variable "aws_region" {
  description = "AWS region to deploy resources into."
  type        = string

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]$", var.aws_region))
    error_message = "aws_region must look like a valid AWS region, e.g. eu-west-1."
  }
}

variable "availability_zone" {
  description = "Availability zone for the public subnet. Must be within aws_region."
  type        = string
}

variable "environment" {
  description = "Deployment environment name, used in tags and resource naming."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "project_name" {
  description = "Project identifier used as a naming/tagging prefix."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,30}$", var.project_name))
    error_message = "project_name must be lowercase alphanumeric with hyphens, starting with a letter."
  }
}

variable "owner" {
  description = "Team or individual accountable for this workload (e.g. an email or Slack handle), applied as a tag."
  type        = string

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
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

variable "root_volume_size" {
  description = "Size, in GiB, of the instance's encrypted root EBS volume."
  type        = number
}

variable "key_name" {
  description = "Name of an existing EC2 key pair (in this account/region) used for SSH access."
  type        = string
}

variable "full_name" {
  description = "Full name (Firstname Lastname) displayed on the web page."
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to SSH into the instance. Must not be 0.0.0.0/0 - restrict to your office/VPN egress IP."
  type        = string
}
