output "provider_url" {
  description = "URL of the OIDC provider"
  value       = local.url
}

output "provider_client_id_list" {
  description = "Client IDs (audiences) of the OIDC provider"
  value       = local.client_id_list
}

output "provider_thumbprint_list" {
  description = "Certificate thumbprints of the OIDC provider"
  value       = local.thumbprint_list
}

output "provider_arn" {
  description = "ARN of the OIDC provider"
  value       = join("", aws_iam_openid_connect_provider.bitbucket[*].arn)
}

output "provider_id" {
  description = "ID of the OIDC provider"
  value       = join("", aws_iam_openid_connect_provider.bitbucket[*].id)
}
