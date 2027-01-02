provider "aws" {
  region = "us-west-2"
}

module "github_oidc_provider" {
  source = "../../modules/github-oidc-provider"
}

output "provider_arn" {
  description = "ARN of the OIDC provider"
  value       = module.github_oidc_provider.provider_arn
}
