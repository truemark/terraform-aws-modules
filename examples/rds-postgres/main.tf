provider "aws" {
  region = "us-west-2"
}

module "vpc" {
  source = "../../modules/vpc"

  name        = "example"
  network     = "10.100.0.0"
  subnet_cidr = "/16"
}

module "db" {
  source = "../../modules/rds-postgres"

  instance_name         = "example"
  database_name         = "example"
  engine_version        = "16.4"
  major_engine_version  = "16"
  family                = "postgres16"
  allocated_storage     = 20
  max_allocated_storage = 100
  replica_count         = 1

  # RDS cannot replicate an instance whose master password it manages.
  manage_master_user_password = false

  ingress_cidrs = [module.vpc.vpc_cidr_block]
  subnet_ids    = module.vpc.private_subnets
  vpc_id        = module.vpc.vpc_id
}

output "endpoint" {
  description = "Connection endpoint"
  value       = module.db.db_instance_endpoint
}
