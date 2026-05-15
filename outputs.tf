###############
# outputs.tf #
#############

output "id" {
  description = "RDS instance identifier"
  value       = aws_db_instance.rds.id
}

output "arn" {
  description = "RDS instance ARN"
  value       = aws_db_instance.rds.arn
}

output "resource_id" {
  description = "RDS resource ID (DbiResourceId)"
  value       = aws_db_instance.rds.resource_id
}

output "endpoint" {
  description = "RDS instance connection endpoint (address:port)"
  value       = aws_db_instance.rds.endpoint
}

output "port" {
  description = "RDS instance port"
  value       = aws_db_instance.rds.port
}

output "db_name" {
  description = "Name of the initial database"
  value       = aws_db_instance.rds.db_name
}

output "username" {
  description = "Master username"
  value       = aws_db_instance.rds.username
  sensitive   = true
}

output "replica_id" {
  description = "Read replica instance identifier"
  value       = var.create_read_replica ? aws_db_instance.replica[0].id : null
}

output "replica_endpoint" {
  description = "Read replica connection endpoint (address:port)"
  value       = var.create_read_replica ? aws_db_instance.replica[0].endpoint : null
}
