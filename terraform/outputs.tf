output "vpc_id" {
  description = "VPC Identifier"
  value       = module.infrastructure.vpc_id
}

output "application_node_ips" {
  description = "Public IP addresses of application cluster nodes"
  value       = module.infrastructure.node_public_ips
}

output "postgres_db_endpoint" {
  description = "PostgreSQL RDS connection endpoint"
  value       = module.infrastructure.database_endpoint
}

output "application_url" {
  description = "Web application URL"
  value       = "http://${length(module.infrastructure.node_public_ips) > 0 ? module.infrastructure.node_public_ips[0] : "localhost"}:3000"
}
