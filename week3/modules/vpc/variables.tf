variable "name_prefix" {
  description = "Prefix applied to all resource Name tags created by this module."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block, e.g. 10.0.0.0/16."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the public subnets. Must fall within vpc_cidr, one per entry in availability_zones."
  type        = list(string)

  validation {
    condition     = alltrue([for c in var.public_subnet_cidrs : can(cidrhost(c, 0))])
    error_message = "public_subnet_cidrs must all be valid IPv4 CIDR blocks."
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the private subnets. Must fall within vpc_cidr, one per entry in availability_zones."
  type        = list(string)

  validation {
    condition     = alltrue([for c in var.private_subnet_cidrs : can(cidrhost(c, 0))])
    error_message = "private_subnet_cidrs must all be valid IPv4 CIDR blocks."
  }
}

variable "availability_zones" {
  description = "Availability zones the public/private subnets are created in, one per subnet CIDR."
  type        = list(string)
}

variable "tags" {
  description = "Common tags merged into every resource created by this module."
  type        = map(string)
}
