output "instance_id" {
  description = "ID of the EC2 web server instance."
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "Public IP address of the web server."
  value       = aws_instance.web.public_ip
}

output "iam_role_arn" {
  description = "ARN of the instance's IAM role (for attaching further policies if needed)."
  value       = aws_iam_role.instance.arn
}
