output "role_name" {
  description = "Name of the IAM role"
  value       = module.bitbucket_service_provisioner.iam_role_name
}

output "role_arn" {
  description = "ARN of the IAM role"
  value       = module.bitbucket_service_provisioner.iam_role_arn
}

output "role_id" {
  description = "Unique ID of the IAM role"
  value       = module.bitbucket_service_provisioner.iam_role_unique_id
}

output "role_path" {
  description = "Path of the IAM role"
  value       = module.bitbucket_service_provisioner.iam_role_path
}

output "terraform_policy_name" {
  description = "Name of the Terraform state policy"
  value       = join("", aws_iam_policy.terraform[*].name)
}

output "terraform_policy_arn" {
  description = "ARN of the Terraform state policy"
  value       = join("", aws_iam_policy.terraform[*].arn)
}

output "terraform_policy_id" {
  description = "ID of the Terraform state policy"
  value       = join("", aws_iam_policy.terraform[*].id)
}
