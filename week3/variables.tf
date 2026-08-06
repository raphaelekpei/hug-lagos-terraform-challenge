variable "aws_region" {
  description = "AWS region to deploy resources into."
  type        = string

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]$", var.aws_region))
    error_message = "aws_region must look like a valid AWS region, e.g. eu-west-1."
  }
}

variable "availability_zones" {
  description = "Two availability zones (within aws_region) the public/private subnets are spread across."
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) == 2
    error_message = "availability_zones must contain exactly 2 AZs."
  }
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

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public subnets (one per AZ in availability_zones)."
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "public_subnet_cidrs must contain exactly 2 CIDR blocks."
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the two private subnets (one per AZ in availability_zones)."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_cidrs) == 2
    error_message = "private_subnet_cidrs must contain exactly 2 CIDR blocks."
  }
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

variable "db_engine" {
  description = "Database engine for the RDS instance."
  type        = string
  default     = "postgres"
}

variable "db_engine_version" {
  description = "Engine version for the RDS instance. Leave null to let AWS pick the current default for db_engine."
  type        = string
  default     = null
}

variable "db_port" {
  description = "TCP port the database listens on. Used both for the RDS instance and the db security group's ingress rule."
  type        = number
  default     = 5432
}

variable "db_instance_class" {
  description = "Instance class for the RDS instance (e.g. db.t3.micro)."
  type        = string
}

variable "db_allocated_storage" {
  description = "Allocated storage, in GiB, for the RDS instance."
  type        = number

  validation {
    condition     = var.db_allocated_storage >= 20
    error_message = "db_allocated_storage must be at least 20 GiB."
  }
}

variable "db_storage_type" {
  description = "Storage type for the RDS instance (e.g. gp3)."
  type        = string
  default     = "gp3"
}

variable "db_name" {
  description = "Name of the initial database created on the RDS instance."
  type        = string
}

variable "db_username" {
  description = "Master username for the RDS instance."
  type        = string
}

variable "db_password" {
  description = "Master password for the RDS instance. Provide via terraform.tfvars (git-ignored) or TF_VAR_db_password."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.db_password) >= 8
    error_message = "db_password must be at least 8 characters."
  }
}

variable "db_multi_az" {
  description = "Whether to deploy the RDS instance across multiple AZs for high availability."
  type        = bool
  default     = false
}
