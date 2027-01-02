output "s3_bucket_id" {
  description = "ID of the bucket"
  value       = join("", aws_s3_bucket.s3[*].id)
}

output "s3_bucket_arn" {
  description = "ARN of the bucket"
  value       = join("", aws_s3_bucket.s3[*].arn)
}

output "s3_bucket_name" {
  description = "Name of the bucket"
  value       = var.name
}

output "s3_bucket_regional_domain_name" {
  description = "Regional domain name of the bucket"
  value       = join("", aws_s3_bucket.s3[*].bucket_regional_domain_name)
}

output "iam_policy_rw_arn" {
  description = "ARN of the read-write policy"
  value       = join("", aws_iam_policy.rw[*].arn)
}

output "iam_policy_rw_id" {
  description = "ID of the read-write policy"
  value       = join("", aws_iam_policy.rw[*].id)
}

output "iam_policy_rw_name" {
  description = "Name of the read-write policy"
  value       = join("", aws_iam_policy.rw[*].name)
}

output "iam_policy_ro_arn" {
  description = "ARN of the read-only policy"
  value       = join("", aws_iam_policy.ro[*].arn)
}

output "iam_policy_ro_id" {
  description = "ID of the read-only policy"
  value       = join("", aws_iam_policy.ro[*].id)
}

output "iam_policy_ro_name" {
  description = "Name of the read-only policy"
  value       = join("", aws_iam_policy.ro[*].name)
}

output "iam_user_rw_arn" {
  description = "ARN of the read-write IAM user"
  value       = join("", aws_iam_user.rw[*].arn)
}

output "iam_user_rw_id" {
  description = "ID of the read-write IAM user"
  value       = join("", aws_iam_user.rw[*].id)
}

output "iam_user_rw_name" {
  description = "Name of the read-write IAM user"
  value       = join("", aws_iam_user.rw[*].name)
}

output "iam_user_ro_arn" {
  description = "ARN of the read-only IAM user"
  value       = join("", aws_iam_user.ro[*].arn)
}

output "iam_user_ro_id" {
  description = "ID of the read-only IAM user"
  value       = join("", aws_iam_user.ro[*].id)
}

output "iam_user_ro_name" {
  description = "Name of the read-only IAM user"
  value       = join("", aws_iam_user.ro[*].name)
}
