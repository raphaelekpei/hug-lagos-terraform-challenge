output "vpc_id" {
  description = "ID of the custom VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = aws_subnet.public.id
}

output "security_group_id" {
  description = "ID of the security group attached to the web server."
  value       = aws_security_group.web_sg.id
}

output "instance_id" {
  description = "ID of the EC2 web server instance."
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "Public IP address of the web server."
  value       = aws_instance.web.public_ip
}

output "website_url" {
  description = "URL to view the deployed web page."
  value       = "http://${aws_instance.web.public_ip}"
}

output "ssh_private_key_path" {
  description = "Local path to the generated private key used for SSH access."
  value       = local_sensitive_file.private_key.filename
}

output "ssh_command" {
  description = "Command to SSH into the instance."
  value       = "ssh -i ${local_sensitive_file.private_key.filename} ubuntu@${aws_instance.web.public_ip}"
}
