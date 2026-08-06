module "vpc" {
  source = "./modules/vpc"

  name_prefix          = local.name_prefix
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  tags                 = local.common_tags
}

module "security_group" {
  source = "./modules/security_group"

  name_prefix      = local.name_prefix
  vpc_id           = module.vpc.vpc_id
  ssh_allowed_cidr = var.ssh_allowed_cidr
  db_port          = var.db_port
  tags             = local.common_tags
}

module "iam" {
  source = "./modules/iam"

  name_prefix = local.name_prefix
  tags        = local.common_tags
}

module "ec2" {
  source = "./modules/ec2"

  name_prefix               = local.name_prefix
  subnet_id                 = module.vpc.public_subnet_ids[0]
  security_group_id         = module.security_group.web_security_group_id
  iam_instance_profile_name = module.iam.instance_profile_name
  instance_type             = var.instance_type
  key_name                  = var.key_name
  root_volume_size          = var.root_volume_size
  full_name                 = var.full_name
  tags                      = local.common_tags
}

module "rds" {
  source = "./modules/rds"

  name_prefix        = local.name_prefix
  private_subnet_ids = module.vpc.private_subnet_ids
  security_group_id  = module.security_group.db_security_group_id
  engine             = var.db_engine
  engine_version     = var.db_engine_version
  port               = var.db_port
  instance_class     = var.db_instance_class
  allocated_storage  = var.db_allocated_storage
  storage_type       = var.db_storage_type
  db_name            = var.db_name
  username           = var.db_username
  password           = var.db_password
  multi_az           = var.db_multi_az
  tags               = local.common_tags
}
