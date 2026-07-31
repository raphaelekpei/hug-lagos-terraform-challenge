module "vpc" {
  source = "../../modules/vpc"

  name_prefix        = local.name_prefix
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
  tags               = local.common_tags
}

module "security_group" {
  source = "../../modules/security_group"

  name_prefix      = local.name_prefix
  vpc_id           = module.vpc.vpc_id
  ssh_allowed_cidr = var.ssh_allowed_cidr
  tags             = local.common_tags
}

module "iam" {
  source = "../../modules/iam"

  name_prefix = local.name_prefix
  tags        = local.common_tags
}

module "ec2" {
  source = "../../modules/ec2"

  name_prefix               = local.name_prefix
  subnet_id                 = module.vpc.public_subnet_id
  security_group_id         = module.security_group.security_group_id
  iam_instance_profile_name = module.iam.instance_profile_name
  instance_type             = var.instance_type
  key_name                  = var.key_name
  root_volume_size          = var.root_volume_size
  full_name                 = var.full_name
  tags                      = local.common_tags
}
