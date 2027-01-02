provider "aws" {
  region = "us-west-2"
}

module "bitbucket_oidc_provisioner" {
  source = "../../modules/bitbucket-oidc-provisioner"

  name                     = "my-service-provisioner"
  provider_urls            = ["https://api.bitbucket.org/2.0/workspaces/my-workspace/pipelines-config/identity/oidc"]
  allowed_repository_uuids = ["{00000000-0000-0000-0000-000000000000}"]
  terraform_s3_prefix      = "my-service"
}

output "role_arn" {
  description = "ARN of the IAM role"
  value       = module.bitbucket_oidc_provisioner.role_arn
}
