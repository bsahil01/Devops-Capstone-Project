variable "environment" {
  description = "Deployment environment (e.g., dev, staging, prod)"
  type        = string
  default     = "production"
}

variable "aws_region" {
  description = "Cloud provider region for provisioning infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name of the DevOps Capstone Project"
  type        = string
  default     = "employee-management"
}

variable "instance_type" {
  description = "Compute instance size"
  type        = string
  default     = "t3.medium"
}

variable "node_count" {
  description = "Number of worker nodes for application workload"
  type        = number
  default     = 2
}

variable "db_name" {
  description = "Name of PostgreSQL database"
  type        = string
  default     = "employeedb"
}

variable "db_username" {
  description = "PostgreSQL administrator username"
  type        = string
  default     = "devops"
}

variable "db_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
  default     = "devopspassword123!"
}
