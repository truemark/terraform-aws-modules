provider "aws" {
  region = "us-west-2"
}

module "gitlab_oidc_provisioner" {
  source = "../../modules/gitlab-oidc-provisioner"

  role_name           = "my-service-provisioner"
  subjects            = ["project_path:my-group/my-service:ref_type:branch:ref:main"]
  terraform_s3_prefix = "my-service"
}

output "role_arn" {
  description = "ARN of the IAM role"
  value       = module.gitlab_oidc_provisioner.role_arn
}
