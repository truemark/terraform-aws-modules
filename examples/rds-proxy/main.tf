provider "aws" {
  region = "us-west-2"
}

variable "cluster_identifier" {
  description = "Identifier of an existing Aurora PostgreSQL cluster"
  type        = string
}

variable "cluster_security_group_id" {
  description = "Security group of the cluster"
  type        = string
}

variable "secret_arn" {
  description = "ARN of the Secrets Manager secret with the database credentials"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC the cluster runs in"
  type        = string
}

variable "subnet_ids" {
  description = "Subnets for the proxy"
  type        = list(string)
}

variable "client_security_group_id" {
  description = "Security group of the clients that connect to the proxy"
  type        = string
}

module "proxy" {
  source = "../../modules/rds-proxy"

  name                    = "example"
  db_cluster_identifier   = var.cluster_identifier
  rds_security_group_id   = var.cluster_security_group_id
  secret_arns             = [var.secret_arn]
  allowed_security_groups = [var.client_security_group_id]
  subnets                 = var.subnet_ids
  vpc_id                  = var.vpc_id
}
