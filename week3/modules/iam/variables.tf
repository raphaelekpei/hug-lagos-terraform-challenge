variable "name_prefix" {
  description = "Prefix applied to all resource Name tags created by this module."
  type        = string
}

variable "tags" {
  description = "Common tags merged into every resource created by this module."
  type        = map(string)
}
