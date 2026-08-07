# HUG Lagos/Ibadan Terraform Challenge — Two-Tier App on AWS

Terraform deploys a secure two-tier environment on AWS: custom VPC with public/private
subnets across two AZs, an Nginx web server in the public tier, and a private,
non-publicly-accessible RDS instance reachable only from the web server.

## Requirements mapping

| Requirement | Module |
| --- | --- |
| VPC, 2 public + 2 private subnets (2 AZs), IGW, NAT gateway, route tables | `modules/vpc` |
| Security groups: web (SSH restricted + HTTP open), DB (web SG only) | `modules/security_group` |
| Compute instance (public subnet, Nginx) | `modules/ec2` (IAM role/instance profile in `modules/iam`) |
| `user_data`: installs Nginx, serves a simple HTML page | `modules/ec2/templates/user_data.sh.tpl` |
| Database instance (private subnet, not publicly accessible, storage/class via variables) | `modules/rds` |

## Structure

```
week3/
├── modules/
│   ├── vpc/              # VPC, public/private subnets, IGW, NAT GW, route tables
│   ├── security_group/   # web-sg (22/80) and db-sg (from web-sg only)
│   ├── iam/               # EC2 instance role (SSM access)
│   ├── ec2/               # web server + user_data
│   └── rds/               # private DB instance
├── main.tf              # module calls
├── variables.tf
├── outputs.tf
├── locals.tf
├── providers.tf
├── versions.tf
├── backend.tf            # S3 state config
└── terraform.tfvars      # git-ignored
```

## Networking

- One VPC (`vpc_cidr`), two public subnets and two private subnets, one per AZ in
  `availability_zones`.
- One Internet Gateway, one public route table (`0.0.0.0/0` → IGW) associated with
  both public subnets.
- One NAT Gateway (in the first public subnet), one private route table
  (`0.0.0.0/0` → NAT) associated with both private subnets.

## Security groups

- **web-sg**: SSH (22) from `ssh_allowed_cidr` only (0.0.0.0/0 rejected at plan
  time), HTTP (80) from anywhere.
- **db-sg**: DB port (`db_port`, default 5432) accepted only from `web-sg` — no
  CIDR-based ingress. The RDS instance also has `publicly_accessible = false`.

## Prerequisites

- Terraform >= 1.10.0
- AWS credentials configured for the target account (e.g. `aws configure` or an
  AWS SSO profile), exported as `AWS_PROFILE` before running Terraform.
- An EC2 key pair:
  ```
  aws ec2 create-key-pair --key-name hug-terraform-challenge-prod \
    --query 'KeyMaterial' --output text > hug-terraform-challenge-prod.pem
  ```

## State

Remote state is in S3 (`backend.tf`), same bucket as week1-and-2 but under its own
key (`hug-terraform-challenge/week3/terraform.tfstate`) so the two stacks don't
collide. Locking is native S3 (`use_lockfile`, Terraform >= 1.10) — no DynamoDB.

## Deploy

Run from `week3/`.

```
terraform init
terraform plan
terraform apply
terraform output
```

Fill in `terraform.tfvars` first — at minimum `key_name`, `ssh_allowed_cidr`, and
`db_password` (or set `TF_VAR_db_password` instead of committing it to a file).

View the page at `http://<instance_public_ip>` (~30-60s after apply for
`user_data` to finish).

SSH: `ssh -i hug-terraform-challenge-prod.pem ubuntu@<instance_public_ip>`

The database is not reachable from outside the VPC by design; to verify
connectivity, SSH into the web instance first and connect from there using
`db_endpoint` from `terraform output`.

Tear down: `terraform destroy`

## Screenshots

| VPC | EC2 console |
| --- | --- |
| ![VPC resource map](screenshots/vpc-console.png) | ![EC2 instance running](screenshots/ec2-console.png) |

| RDS console | Web page |
| --- | --- |
| ![RDS instance running](screenshots/rds-console.png) | ![Deployed web page](screenshots/webpage.png) |
