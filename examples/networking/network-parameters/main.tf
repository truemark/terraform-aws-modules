provider "aws" {
  region = "us-west-2"
}

# Reads the parameters that the vpc example stores.
module "parameters" {
  source = "../../../modules/networking/network-parameters"

  name = "example"
}

output "private_subnet_ids" {
  description = "Private subnet IDs of the example network"
  value       = module.parameters.private_subnet_ids
}
