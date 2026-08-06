# use_lockfile enables S3's native state locking (Terraform >= 1.10) -
# no DynamoDB lock table required.
terraform {
  backend "s3" {
    bucket       = "hug-terraform-challenge-tfstate-515819869839"
    key          = "hug-terraform-challenge/week3/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
}
