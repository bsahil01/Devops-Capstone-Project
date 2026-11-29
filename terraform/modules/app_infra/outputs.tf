output "vpc_id" {
  description = "ID of the provisioned VPC"
  value       = aws_vpc.main.id
}

output "node_public_ips" {
  description = "Public IP addresses of provisioned compute instances"
  value       = aws_instance.app_nodes[*].public_ip
}

output "database_endpoint" {
  description = "Connection endpoint of PostgreSQL database instance"
  value       = aws_db_instance.postgres.endpoint
}
