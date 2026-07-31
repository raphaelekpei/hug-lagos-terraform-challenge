terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Partial backend configuration: real values are supplied via
  # `terraform init -backend-config=backend.hcl` (see README). Keeping the
  # bucket/key out of version control means the same code can be reused for
  # other environments without editing this block.
  backend "s3" {}
}
