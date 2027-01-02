output "provisioner_arn" {
  description = "ARN of the IAM user"
  value       = join("", aws_iam_user.provisioner[*].arn)
}

output "provisioner_id" {
  description = "ID of the IAM user"
  value       = join("", aws_iam_user.provisioner[*].id)
}

output "s3_provisioner_policy_arn" {
  description = "ARN of the Terraform state policy"
  value       = join("", aws_iam_policy.s3_provisioner[*].arn)
}

output "provisioner_policy_arn" {
  description = "ARN of the policy created from `policy`"
  value       = join("", aws_iam_policy.provisioner[*].arn)
}
