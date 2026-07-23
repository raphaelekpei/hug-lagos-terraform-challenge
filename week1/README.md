# HUG Lagos/Ibadan Terraform Challenge — Basic Web Server on AWS

Terraform build of a simple Nginx web server on AWS, split into reusable modules
with a per-environment root and remote state.

## Challenge requirements

| Requirement | Where it's implemented |
| --- | --- |
| Custom VPC | `modules/networking` |
| Public subnet | `modules/networking` |
| Internet Gateway | `modules/networking` |
| Route table | `modules/networking` |
| Security group allowing SSH (22) and HTTP (80) | `modules/security` |
| Compute instance in the public subnet | `modules/compute` |
| Instance boots via `user_data`, installs Nginx, serves a page with your full name and "HUG Lagos/Ibadan Terraform Challenge" | `modules/compute/templates/user_data.sh.tpl` |

## Architecture

```
week1/
├── modules/
│   ├── networking/    # VPC, public subnet, IGW, route table
│   ├── security/      # Security group (SSH restricted, HTTP open)
│   └── compute/       # AMI lookup, EC2 instance, user_data
└── environments/
    └── prod/          # Root module: wires the three modules together
        ├── versions.tf         # Provider + backend requirements
        ├── providers.tf        # AWS provider, default_tags
        ├── locals.tf           # Naming prefix, common tags
        ├── variables.tf        # Inputs, all required, with validation
        ├── main.tf             # Module calls
        ├── outputs.tf
        ├── backend.hcl.example # Template for remote state config (copy -> backend.hcl)
        └── terraform.tfvars    # Environment-specific values (git-ignored)
```

Adding another environment (staging, dev) means adding a new
`environments/<name>/` directory that calls the same three modules with different
variable values — no module code changes required.

The security group restricts SSH to a single CIDR you provide (`ssh_allowed_cidr`,
rejected at plan time if left as `0.0.0.0/0`), and HTTP is open to the world so the
page is publicly viewable.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.10.0
  (needed for S3 native state locking)
- An AWS account with credentials configured locally (`aws configure`, or
  `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` / `AWS_SESSION_TOKEN`)
- An existing EC2 key pair for SSH access:
  ```
  aws ec2 create-key-pair --key-name hug-terraform-challenge-prod \
    --query 'KeyMaterial' --output text > hug-terraform-challenge-prod.pem
  chmod 400 hug-terraform-challenge-prod.pem   # not needed on Windows
  ```
- An S3 bucket for remote state (see below)

## One-time: bootstrap remote state

State is stored in S3 with S3's native locking (`use_lockfile`, Terraform >= 1.10) —
no DynamoDB lock table needed. Create the bucket once, out of band:

```
aws s3api create-bucket --bucket <your-unique-bucket-name> --region eu-west-1 \
  --create-bucket-configuration LocationConstraint=eu-west-1
aws s3api put-bucket-versioning --bucket <your-unique-bucket-name> \
  --versioning-configuration Status=Enabled
aws s3api put-bucket-encryption --bucket <your-unique-bucket-name> \
  --server-side-encryption-configuration '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
```

Then, inside `environments/prod/`:

```
cp backend.hcl.example backend.hcl
# edit backend.hcl with your bucket name
```

`backend.hcl` is git-ignored (bucket/account details shouldn't live in version control).

## Deployment instructions

All commands run from `environments/prod/`.

1. **Set variable values.** Every variable is required (no defaults in code), so
   fill in `terraform.tfvars` — at minimum your own key pair and IP:
   ```hcl
   key_name         = "hug-terraform-challenge-prod"
   ssh_allowed_cidr = "<your public IP>/32"
   ```

2. **Initialize Terraform with the backend config:**
   ```
   terraform init -backend-config=backend.hcl
   ```

3. **Review the plan:**
   ```
   terraform plan
   ```

4. **Apply:**
   ```
   terraform apply
   ```

5. **Get the outputs:**
   ```
   terraform output
   ```

6. **View the web page** (give `user_data` ~30-60 seconds after creation):
   ```
   http://<instance_public_ip>
   ```

7. **Connect via SSH:**
   ```
   ssh -i hug-terraform-challenge-prod.pem ubuntu@<instance_public_ip>
   ```

8. **Tear down when done:**
   ```
   terraform destroy
   ```

## Screenshots

| Web page | EC2 console |
| --- | --- |
| ![Deployed web page](screenshots/webpage.png) | ![EC2 instance running](screenshots/ec2-console.png) |

## Deliverables checklist

- [x] Terraform code (this repository)
- [x] Screenshot of the deployed web page (`screenshots/webpage.png`)
- [x] Screenshot of the AWS EC2 console showing the instance running (`screenshots/ec2-console.png`)
- [x] LinkedIn post explaining the implementation, tagging HUG Lagos and HUG Ibadan
