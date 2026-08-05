variable "name_prefix" {
  description = "Prefix applied to all resource Name tags created by this module."
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet the instance is launched into."
  type        = string
}

variable "security_group_id" {
  description = "ID of the security group attached to the instance."
  type        = string
}

variable "iam_instance_profile_name" {
  description = "Name of the IAM instance profile to attach to the instance."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the web server."
  type        = string
}

variable "key_name" {
  description = "Name of an existing EC2 key pair used for SSH access. Create it out of band (e.g. `aws ec2 create-key-pair`) - this module does not generate or store private key material."
  type        = string
}

variable "root_volume_size" {
  description = "Size, in GiB, of the encrypted root EBS volume."
  type        = number

  validation {
    condition     = var.root_volume_size >= 8
    error_message = "root_volume_size must be at least 8 GiB."
  }
}

variable "full_name" {
  description = "Full name (Firstname Lastname) displayed on the web page."
  type        = string

  validation {
    condition     = length(trimspace(var.full_name)) > 0
    error_message = "full_name must not be empty."
  }
}

variable "tags" {
  description = "Common tags merged into every resource created by this module."
  type        = map(string)
}
