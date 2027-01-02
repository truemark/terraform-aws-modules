output "provider_arn" {
  description = "ARN of the OIDC provider"
  value       = join("", aws_iam_openid_connect_provider.github[*].arn)
}

output "provider_id" {
  description = "ID of the OIDC provider"
  value       = join("", aws_iam_openid_connect_provider.github[*].id)
}
