terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Invoke reusable infrastructure module
module "infrastructure" {
  source = "./modules/app_infra"

  environment   = var.environment
  project_name  = var.project_name
  instance_type = var.instance_type
  node_count    = var.node_count
  db_name       = var.db_name
  db_username   = var.db_username
  db_password   = var.db_password
}
