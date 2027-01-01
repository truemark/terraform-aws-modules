output "security_group_id" {
  description = "The ID of the security group created for the proxy"
  value       = one(aws_security_group.proxy[*].id)
}
