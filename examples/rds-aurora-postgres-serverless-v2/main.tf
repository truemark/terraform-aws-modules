provider "aws" {
  region = "us-west-2"
}

data "aws_kms_alias" "rds" {
  name = "alias/aws/rds"
}

module "vpc" {
  source = "../../modules/vpc"

  name        = "example"
  network     = "10.100.0.0"
  subnet_cidr = "/16"
}

module "db" {
  source = "../../modules/rds-aurora-postgres-serverless-v2"

  cluster_identifier    = "example"
  database_name         = "example"
  kms_key_alias         = data.aws_kms_alias.rds.name
  writer_instance_class = "db.serverless"
  reader_instance_class = "db.serverless"
  reader_instance_count = 1
  ingress_cidr_blocks   = [module.vpc.vpc_cidr_block]
  subnet_ids            = module.vpc.private_subnets
  vpc_id                = module.vpc.vpc_id
}

output "endpoint" {
  description = "Writer endpoint"
  value       = module.db.endpoint
}
