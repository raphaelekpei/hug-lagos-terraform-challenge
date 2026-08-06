locals {
  name_prefix = "${var.project_name}-${var.environment}-two-tier"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "terraform"
  }
}
