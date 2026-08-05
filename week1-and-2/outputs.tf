output "vpc_id" {
  description = "ID of the VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = module.vpc.public_subnet_id
}

output "security_group_id" {
  description = "ID of the web server's security group."
  value       = module.security_group.security_group_id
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
