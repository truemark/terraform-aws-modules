provider "aws" {
  region = "us-west-2"
}

variable "custom_iam_instance_profile" {
  description = "Instance profile for the RDS Custom host. Its name must start with AWSRDSCustom."
  type        = string
}

variable "engine_version" {
  description = "RDS Custom for SQL Server engine version to deploy"
  type        = string
}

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
  source = "../../modules/rds-custom-mssql"

  instance_name               = "example"
  custom_iam_instance_profile = var.custom_iam_instance_profile
  engine_version              = var.engine_version
  family                      = "15"
  major_engine_version        = "15.00"
  allocated_storage           = 400
  kms_key_id                  = aws_kms_key.db.arn
  ingress_cidrs               = [module.vpc.vpc_cidr_block]
  subnet_ids                  = module.vpc.private_subnets
  vpc_id                      = module.vpc.vpc_id
}
