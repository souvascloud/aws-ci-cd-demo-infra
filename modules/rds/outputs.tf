##############################################
# OUTPUTS for RDS PostgreSQL Module
##############################################

output "db_endpoint" {
  value = aws_db_instance.postgres.address
}

output "db_port" {
  value = aws_db_instance.postgres.port
}

output "db_subnet_group" {
  value = aws_db_subnet_group.this.name
}

output "db_identifier" {
  value = aws_db_instance.postgres.identifier
}
