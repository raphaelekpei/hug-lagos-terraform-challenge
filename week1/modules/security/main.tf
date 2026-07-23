# Security group has no inline ingress/egress blocks: separate
# aws_vpc_security_group_*_rule resources avoid the whole-block replacement
# and drift issues inline rules have, and let each rule be tagged/managed
# independently.
resource "aws_security_group" "web" {
  name        = "${var.name_prefix}-web-sg"
  description = "Web server access: SSH from a restricted CIDR, HTTP from anywhere"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, { Name = "${var.name_prefix}-web-sg" })
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.web.id
  description       = "SSH from allowed CIDR"
  cidr_ipv4         = var.ssh_allowed_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"

  tags = merge(var.tags, { Name = "${var.name_prefix}-allow-ssh" })
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.web.id
  description       = "HTTP from anywhere"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"

  tags = merge(var.tags, { Name = "${var.name_prefix}-allow-http" })
}

resource "aws_vpc_security_group_egress_rule" "all_outbound" {
  security_group_id = aws_security_group.web.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"

  tags = merge(var.tags, { Name = "${var.name_prefix}-allow-all-egress" })
}
