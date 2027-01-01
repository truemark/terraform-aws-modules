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
  source = "../../modules/rds-oracle"

  instance_name     = "example"
  database_name     = "EXAMPLE"
  allocated_storage = 400
  license_model     = "bring-your-own-license"
  ingress_cidrs     = [module.vpc.vpc_cidr_block]

  db_options = [
    {
      option_name = "Timezone"
      option_settings = [{
        name  = "TIME_ZONE"
        value = "UTC"
      }]
    }
  ]

  subnet_ids = module.vpc.private_subnets
  vpc_id     = module.vpc.vpc_id
}
