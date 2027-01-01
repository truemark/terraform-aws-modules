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
  source = "../../modules/rds-aurora-postgres"

  name           = "example"
  database_name  = "example"
  engine_version = "16.4"
  family         = "aurora-postgresql16"
  replica_count  = 0
  ingress_cidrs  = [module.vpc.vpc_cidr_block]
  subnets        = module.vpc.private_subnets
  vpc_id         = module.vpc.vpc_id
}

output "endpoint" {
  description = "Writer endpoint"
  value       = module.db.cluster_endpoint
}
