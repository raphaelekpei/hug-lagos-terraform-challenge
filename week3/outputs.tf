output "vpc_id" {
  description = "ID of the VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = module.vpc.private_subnet_ids
}

output "web_security_group_id" {
  description = "ID of the web server's security group."
  value       = module.security_group.web_security_group_id
}

output "db_security_group_id" {
  description = "ID of the database's security group."
  value       = module.security_group.db_security_group_id
}

output "instance_id" {
  description = "ID of the EC2 web server instance."
  value       = module.ec2.instance_id
}

output "instance_public_ip" {
  description = "Public IP address of the web server."
  value       = module.ec2.public_ip
}

output "website_url" {
  description = "URL to view the deployed web page."
  value       = "http://${module.ec2.public_ip}"
}

output "ssh_command" {
  description = "Command to SSH into the instance using your own private key for key_name."
  value       = "ssh -i /path/to/${var.key_name}.pem ubuntu@${module.ec2.public_ip}"
}

output "db_instance_id" {
  description = "ID of the RDS instance."
  value       = module.rds.db_instance_id
}

output "db_endpoint" {
  description = "Connection endpoint of the RDS instance (host:port). Reachable only from the web server's security group."
  value       = module.rds.db_endpoint
}
