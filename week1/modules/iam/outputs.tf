output "instance_profile_name" {
  description = "Name of the instance profile, for attaching to an EC2 instance."
  value       = aws_iam_instance_profile.instance.name
}

output "role_arn" {
  description = "ARN of the instance's IAM role (for attaching further policies if needed)."
  value       = aws_iam_role.instance.arn
}
