output "vpc_id" {
  description = "ID of the VPC."
  value       = module.networking.vpc_id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = module.networking.public_subnet_id
}

output "security_group_id" {
  description = "ID of the web server's security group."
  value       = module.security.security_group_id
}

output "instance_id" {
  description = "ID of the EC2 web server instance."
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "Public IP address of the web server."
  value       = module.compute.public_ip
}

output "website_url" {
  description = "URL to view the deployed web page."
  value       = "http://${module.compute.public_ip}"
}

output "ssh_command" {
  description = "Command to SSH into the instance using your own private key for key_name."
  value       = "ssh -i /path/to/${var.key_name}.pem ubuntu@${module.compute.public_ip}"
}
