# Maps old module addresses (networking/security/compute) to the new
# per-service modules (vpc/security_group/iam/ec2) so that this refactor
# is a pure code reorganization: `terraform plan` shows no diff, and the
# already-deployed VPC/SG/instance are neither destroyed nor recreated.

moved {
  from = module.networking.aws_vpc.main
  to   = module.vpc.aws_vpc.main
}

moved {
  from = module.networking.aws_subnet.public
  to   = module.vpc.aws_subnet.public
}

moved {
  from = module.networking.aws_internet_gateway.igw
  to   = module.vpc.aws_internet_gateway.igw
}

moved {
  from = module.networking.aws_route_table.public
  to   = module.vpc.aws_route_table.public
}

moved {
  from = module.networking.aws_route_table_association.public
  to   = module.vpc.aws_route_table_association.public
}

moved {
  from = module.security.aws_security_group.web
  to   = module.security_group.aws_security_group.web
}

moved {
  from = module.security.aws_vpc_security_group_ingress_rule.ssh
  to   = module.security_group.aws_vpc_security_group_ingress_rule.ssh
}

moved {
  from = module.security.aws_vpc_security_group_ingress_rule.http
  to   = module.security_group.aws_vpc_security_group_ingress_rule.http
}

moved {
  from = module.security.aws_vpc_security_group_egress_rule.all_outbound
  to   = module.security_group.aws_vpc_security_group_egress_rule.all_outbound
}

moved {
  from = module.compute.aws_iam_role.instance
  to   = module.iam.aws_iam_role.instance
}

moved {
  from = module.compute.aws_iam_role_policy_attachment.ssm
  to   = module.iam.aws_iam_role_policy_attachment.ssm
}

moved {
  from = module.compute.aws_iam_instance_profile.instance
  to   = module.iam.aws_iam_instance_profile.instance
}

moved {
  from = module.compute.aws_instance.web
  to   = module.ec2.aws_instance.web
}
