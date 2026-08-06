output "db_instance_id" {
  description = "ID of the RDS instance."
  value       = aws_db_instance.main.id
}

output "db_address" {
  description = "Hostname of the RDS instance (no port)."
  value       = aws_db_instance.main.address
}

output "db_endpoint" {
  description = "Connection endpoint of the RDS instance (host:port)."
  value       = aws_db_instance.main.endpoint
}

output "db_port" {
  description = "Port the RDS instance listens on."
  value       = aws_db_instance.main.port
}
