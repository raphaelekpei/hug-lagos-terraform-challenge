variable "name_prefix" {
  description = "Prefix applied to all resource Name tags created by this module."
  type        = string
}

variable "private_subnet_ids" {
  description = "IDs of the private subnets (in at least 2 AZs) the DB subnet group spans."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "private_subnet_ids must contain at least 2 subnets in different AZs."
  }
}

variable "security_group_id" {
  description = "ID of the security group attached to the DB instance."
  type        = string
}

variable "engine" {
  description = "Database engine (e.g. postgres, mysql)."
  type        = string
}

variable "engine_version" {
  description = "Engine version. Leave null to let AWS pick the current default for engine."
  type        = string
  default     = null
}

variable "port" {
  description = "TCP port the database listens on."
  type        = number
}

variable "instance_class" {
  description = "Instance class for the DB instance (e.g. db.t3.micro)."
  type        = string
}

variable "allocated_storage" {
  description = "Allocated storage, in GiB, for the DB instance."
  type        = number
}

variable "storage_type" {
  description = "Storage type for the DB instance (e.g. gp3)."
  type        = string
}

variable "db_name" {
  description = "Name of the initial database created on the instance."
  type        = string
}

variable "username" {
  description = "Master username for the DB instance."
  type        = string
}

variable "password" {
  description = "Master password for the DB instance."
  type        = string
  sensitive   = true
}

variable "multi_az" {
  description = "Whether to deploy the DB instance across multiple AZs for high availability."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common tags merged into every resource created by this module."
  type        = map(string)
}
