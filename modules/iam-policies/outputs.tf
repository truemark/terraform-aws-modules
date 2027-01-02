output "policies" {
  description = "JSON of every bundled policy, keyed by name"
  value       = local.policies
}

output "created_policy_arns" {
  description = "ARNs of the created policies, keyed by name"
  value       = local.created_policy_arns
}

output "created_policy_ids" {
  description = "IDs of the created policies, keyed by name"
  value       = local.created_policy_ids
}
