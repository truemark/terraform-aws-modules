provider "aws" {
  region = "us-west-2"
}

module "github_oidc_provisioner" {
  source = "../../modules/github-oidc-provisioner"

  name                = "my-service-provisioner"
  subjects            = ["my-org/my-service:ref:refs/heads/main"]
  terraform_s3_prefix = "my-service"
}

output "role_arn" {
  description = "ARN of the IAM role"
  value       = module.github_oidc_provisioner.role_arn
}
