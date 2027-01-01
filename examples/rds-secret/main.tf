provider "aws" {
  region = "us-west-2"
}

variable "cluster_identifier" {
  description = "Identifier of an existing Aurora cluster"
  type        = string
}

module "secret" {
  source = "../../modules/rds-secret"

  identifier = var.cluster_identifier
  name       = "app"
}

output "secret_arn" {
  description = "ARN of the secret"
  value       = module.secret.secret_arn
}
