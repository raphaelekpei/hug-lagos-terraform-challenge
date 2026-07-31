# HUG Lagos/Ibadan Terraform Challenge — Basic Web Server on AWS

Terraform deploys an Nginx web server on AWS: custom VPC, public subnet, EC2 instance.

## Requirements mapping

| Requirement | Module |
| --- | --- |
| VPC, public subnet, IGW, route table | `modules/vpc` |
| Security group: SSH (22) + HTTP (80) | `modules/security_group` |
| Compute instance | `modules/ec2` (IAM role/instance profile in `modules/iam`) |
| `user_data`: installs Nginx, serves name + challenge page | `modules/ec2/templates/user_data.sh.tpl` |

## Structure

```
week1/
├── modules/
│   ├── vpc/
│   ├── security_group/
│   ├── iam/
│   └── ec2/
├── main.tf              # module calls
├── variables.tf
├── outputs.tf
├── locals.tf
├── providers.tf
├── versions.tf
├── backend.tf            # S3 state config
└── terraform.tfvars      # git-ignored
```

SSH is restricted to `ssh_allowed_cidr` (0.0.0.0/0 rejected at plan time). HTTP is open.

## Prerequisites

- Terraform >= 1.10.0
- AWS credentials configured (`aws configure`)
- An EC2 key pair:
  ```
  aws ec2 create-key-pair --key-name hug-terraform-challenge-prod \
    --query 'KeyMaterial' --output text > hug-terraform-challenge-prod.pem
  ```

## State

Remote state is in S3 (`backend.tf`), bucket already provisioned for this account. Locking is native S3 (`use_lockfile`, Terraform >= 1.10) — no DynamoDB.

## Deploy

Run from `week1/`.

```
terraform init
terraform plan
terraform apply
terraform output
```

Fill in `terraform.tfvars` first — at minimum `key_name` and `ssh_allowed_cidr`.

View the page at `http://<instance_public_ip>` (~30-60s after apply for `user_data` to finish).

SSH: `ssh -i hug-terraform-challenge-prod.pem ubuntu@<instance_public_ip>`

Tear down: `terraform destroy`

## Screenshots

| Web page | EC2 console |
| --- | --- |
| ![Deployed web page](screenshots/webpage.png) | ![EC2 instance running](screenshots/ec2-console.png) |
