provider "aws" {
  region = "us-west-2"
}

module "vpc" {
  source = "../../../modules/networking/vpc"

  name        = "example"
  network     = "10.100.0.0"
  subnet_cidr = "/16"
}

module "nat" {
  source = "../../../modules/networking/nat-instance"

  name                        = "example"
  vpc_id                      = module.vpc.vpc_id
  public_subnet               = module.vpc.public_subnets[0]
  private_subnets_cidr_blocks = module.vpc.private_subnets_cidr_blocks
  private_route_table_ids     = module.vpc.private_route_table_ids
}

resource "aws_eip" "nat" {
  network_interface = module.nat.eni_id
}

output "nat_public_ip" {
  description = "Public IP that private subnets use for outbound traffic"
  value       = aws_eip.nat.public_ip
}
