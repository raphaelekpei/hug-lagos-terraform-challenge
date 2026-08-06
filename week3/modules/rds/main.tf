resource "aws_db_subnet_group" "main" {
  name       = "${var.name_prefix}-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = merge(var.tags, { Name = "${var.name_prefix}-db-subnet-group" })
}

resource "aws_db_instance" "main" {
  identifier     = "${var.name_prefix}-db"
  engine         = var.engine
  engine_version = var.engine_version
  instance_class = var.instance_class
  port           = var.port

  allocated_storage = var.allocated_storage
  storage_type      = var.storage_type
  storage_encrypted = true

  db_name  = var.db_name
  username = var.username
  password = var.password

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.security_group_id]

  # Private tier: no public endpoint, reachable only from the web SG.
  publicly_accessible = false
  multi_az            = var.multi_az

  # Learning-challenge environment: skip the final snapshot so `terraform
  # destroy` doesn't leave orphaned billable resources behind.
  skip_final_snapshot = true

  tags = merge(var.tags, { Name = "${var.name_prefix}-db" })
}
