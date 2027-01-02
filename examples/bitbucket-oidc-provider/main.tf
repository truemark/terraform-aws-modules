provider "aws" {
  region = "us-west-2"
}

module "bitbucket_oidc_provider" {
  source = "../../modules/bitbucket-oidc-provider"

  workspace_name = "my-workspace"
  workspace_uuid = "{00000000-0000-0000-0000-000000000000}"
}

output "provider_arn" {
  description = "ARN of the OIDC provider"
  value       = module.bitbucket_oidc_provider.provider_arn
}
