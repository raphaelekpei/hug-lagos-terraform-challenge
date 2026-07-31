# Partial backend configuration: real values are supplied via
# `terraform init -backend-config=backend.hcl` (see README). Keeping the
# bucket/key out of version control means the same code can be reused for
# other environments without editing this block.
terraform {
  backend "s3" {}
}
