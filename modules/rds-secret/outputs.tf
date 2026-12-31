output "password" {
  description = "The password stored in the secret, including one set outside Terraform"
  value       = join("", [for v in concat(aws_secretsmanager_secret_version.cluster_secret, aws_secretsmanager_secret_version.instance_secret) : jsondecode(v.secret_string).password])
  sensitive   = true
}

output "secret_id" {
  description = "The ID of the secret"
  value       = join("", aws_secretsmanager_secret.secret.*.id)
}

output "secret_arn" {
  description = "The ARN of the secret"
  value       = join("", aws_secretsmanager_secret.secret.*.arn)
}
