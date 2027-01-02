provider "aws" {
  region = "us-west-2"
}

module "iam_policies" {
  source = "../../modules/iam-policies"

  create_policies = ["AllowPushToECR", "DenySensitiveData"]
}

output "created_policy_arns" {
  description = "ARNs of the created policies"
  value       = module.iam_policies.created_policy_arns
}
