variable "name_prefix" {
  description = "Prefix applied to all resource Name tags created by this module."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC the security groups are created in."
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to reach port 22 on the web security group. Must not be 0.0.0.0/0 in production."
  type        = string

  validation {
    condition     = can(cidrhost(var.ssh_allowed_cidr, 0))
    error_message = "ssh_allowed_cidr must be a valid IPv4 CIDR block, e.g. 203.0.113.10/32."
  }

  validation {
    condition     = var.ssh_allowed_cidr != "0.0.0.0/0"
    error_message = "ssh_allowed_cidr must not be 0.0.0.0/0 in production. Restrict it to a known office/VPN egress IP."
  }
}

variable "db_port" {
  description = "TCP port the database listens on. Only the web security group may reach it."
  type        = number
}

variable "tags" {
  description = "Common tags merged into every resource created by this module."
  type        = map(string)
}
