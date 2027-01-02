output "role_name" {
  description = "Name of the IAM role"
  value       = var.create_role ? aws_iam_role.gitlab_provisioner[0].name : null
}

output "role_arn" {
  description = "ARN of the IAM role"
  value       = var.create_role ? aws_iam_role.gitlab_provisioner[0].arn : null
}

output "role_id" {
  description = "Unique ID of the IAM role"
  value       = var.create_role ? aws_iam_role.gitlab_provisioner[0].unique_id : null
}

output "role_path" {
  description = "Path of the IAM role"
  value       = var.create_role ? aws_iam_role.gitlab_provisioner[0].path : null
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
