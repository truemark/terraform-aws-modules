provider "aws" {
  region = "us-west-2"
}

module "gitlab_oidc_provider" {
  source = "../../modules/gitlab-oidc-provider"
}

output "provider_arn" {
  description = "ARN of the OIDC provider"
  value       = module.gitlab_oidc_provider.provider_arn
}
