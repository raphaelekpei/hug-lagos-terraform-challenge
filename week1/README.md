# HUG Lagos/Ibadan Terraform Challenge — Basic Web Server on AWS

A modular, production-oriented Terraform build of a simple Nginx web server on AWS.
Originally a flat single-directory config; restructured into reusable modules with a
per-environment root, remote state, and the security/hardening defaults expected of a
prod workload.

## Architecture

```
week1/
├── modules/
│   ├── networking/    # VPC, public subnet, IGW, route table
│   ├── security/       # Security group (SSH restricted, HTTP open, all egress)
│   └── compute/        # AMI lookup, IAM role for SSM, hardened EC2 instance, user_data
└── environments/
    └── prod/           # Root module: wires the three modules together for prod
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

## What gets created

- A custom VPC (`vpc_cidr`, default suggestion `10.0.0.0/16`)
- A public subnet (`public_subnet_cidr`) with auto-assigned public IPs
- An Internet Gateway and a public route table routing `0.0.0.0/0` to it
- A security group allowing inbound HTTP (80) from anywhere and SSH (22) **only**
  from `ssh_allowed_cidr` (the config refuses `0.0.0.0/0` for SSH — see Validation
  below), built from separate `aws_vpc_security_group_ingress_rule` /
  `egress_rule` resources rather than inline SG blocks
- An EC2 instance (Ubuntu 22.04) in the public subnet, with:
  - An encrypted `gp3` root volume
  - IMDSv2 enforced (`http_tokens = "required"`)
  - An IAM instance profile with `AmazonSSMManagedInstanceCore`, so the instance
    is reachable via SSM Session Manager even without the SSH path
  - `user_data_replace_on_change = true`, so the instance is replaced (not silently
    drifted) if the boot script changes
- A `user_data` script that installs Nginx and serves a page showing the challenge
  participant's name and "HUG Lagos/Ibadan Terraform Challenge"

This intentionally stays a single instance per the challenge brief ("A Compute
(Instance) in the public subnet"). See **Beyond this challenge** for what a
highly-available version would add.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.10.0
  (needed for S3 native state locking)
- An AWS account with credentials configured locally (`aws configure`, or
  `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` / `AWS_SESSION_TOKEN`)
- An existing EC2 key pair for SSH access — this config does not generate or
  store private key material:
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

1. **Set variable values.**
   `terraform.tfvars` in this directory already has sensible defaults for
   region, project naming, and the instance — but every variable is required
   (no defaults in code), so at minimum set your own:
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

7. **Connect to the instance**, either via your key pair:
   ```
   ssh -i hug-terraform-challenge-prod.pem ubuntu@<instance_public_ip>
   ```
   or via SSM Session Manager (no open port needed):
   ```
   aws ssm start-session --target <instance_id>
   ```

8. **Tear down when done:**
   ```
   terraform destroy
   ```

## Validation & hardening baked into the config

- `ssh_allowed_cidr` is rejected at plan time if it's `0.0.0.0/0`.
- `vpc_cidr`, `public_subnet_cidr`, and `ssh_allowed_cidr` are checked with
  `can(cidrhost(...))` to reject malformed CIDRs early.
- `aws_region` and `project_name` are checked against a regex.
- `environment` must be one of `dev`, `staging`, `prod`.
- `key_name` is looked up via a data source, so a typo'd/missing key pair fails
  at plan time instead of at instance launch.
- Provider `default_tags` (Project, Environment, Owner, ManagedBy) apply to
  every resource automatically — no per-resource tag repetition.

## Beyond this challenge (not implemented here, by design)

The brief calls for a single compute instance, so these are documented as the
natural next iteration rather than built:

- Auto Scaling Group + Application Load Balancer across multiple AZs for
  actual high availability
- CloudWatch alarms / dashboards for the instance and Nginx
- Removing the SSH security group rule entirely in favor of SSM-only access
- A dedicated state-bootstrap Terraform config (currently a couple of `aws s3api`
  commands) so the state bucket itself is code-managed

## Screenshots

| Web page | EC2 console |
| --- | --- |
| ![Deployed web page](screenshots/webpage.png) | ![EC2 instance running](screenshots/ec2-console.png) |

## Deliverables checklist

- [x] Terraform code (this repository)
- [x] Screenshot of the deployed web page (`screenshots/webpage.png`)
- [x] Screenshot of the AWS EC2 console showing the instance running (`screenshots/ec2-console.png`)
- [ ] LinkedIn post explaining the implementation, tagging HUG Lagos and HUG Ibadan
