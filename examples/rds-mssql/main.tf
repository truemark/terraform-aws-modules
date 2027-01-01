provider "aws" {
  region = "us-west-2"
}

data "aws_caller_identity" "current" {}

module "vpc" {
  source = "../../modules/vpc"

  name        = "example"
  network     = "10.100.0.0"
  subnet_cidr = "/16"
}

resource "aws_kms_key" "db" {
  description = "example database key"
}

module "db" {
  source = "../../modules/rds-mssql"

  account_id    = data.aws_caller_identity.current.account_id
  instance_name = "example"
  db_options    = []
  iops          = null
  storage_type  = "gp3"
  kms_key_id    = aws_kms_key.db.arn
  ingress_cidrs = [module.vpc.vpc_cidr_block]
  subnets       = module.vpc.private_subnets
  vpc_id        = module.vpc.vpc_id
}

output "endpoint" {
  description = "Connection endpoint"
  value       = module.db.db_instance_endpoint
}
