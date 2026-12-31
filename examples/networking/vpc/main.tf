provider "aws" {
  region = "us-west-2"
}

module "vpc" {
  source = "../../../modules/networking/vpc"

  name        = "example"
  network     = "10.100.0.0"
  subnet_cidr = "/16"
  nat_type    = "single_az"
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}
