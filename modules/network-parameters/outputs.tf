output "vpc_parameter_path" {
  description = "Path of the SSM parameter that stores the VPC"
  value       = local.vpc_path
}

output "vpc_parameter_id" {
  description = "ID of the SSM parameter that stores the VPC (empty string when not created)"
  value       = join("", aws_ssm_parameter.vpc[*].id)
}

output "vpc_parameter_arn" {
  description = "ARN of the SSM parameter that stores the VPC (empty string when not created)"
  value       = join("", aws_ssm_parameter.vpc[*].arn)
}

output "azs_parameter_path" {
  description = "Path of the SSM parameter that stores the availability zones"
  value       = local.azs_path
}

output "azs_parameter_ids" {
  description = "ID of the SSM parameter that stores the availability zones (empty list when not created)"
  value       = aws_ssm_parameter.azs[*].id
}

output "azs_parameter_arns" {
  description = "ARN of the SSM parameter that stores the availability zones (empty list when not created)"
  value       = aws_ssm_parameter.azs[*].arn
}

output "public_subnets_parameter_path" {
  description = "Path of the SSM parameter that stores the public subnets"
  value       = local.public_subnets_path
}

output "public_subnets_parameter_ids" {
  description = "ID of the SSM parameter that stores the public subnets (empty list when not created)"
  value       = aws_ssm_parameter.public_subnets[*].id
}

output "public_subnets_parameter_arns" {
  description = "ARN of the SSM parameter that stores the public subnets (empty list when not created)"
  value       = aws_ssm_parameter.public_subnets[*].arn
}

output "private_subnets_parameter_path" {
  description = "Path of the SSM parameter that stores the private subnets"
  value       = local.private_subnets_path
}

output "private_subnets_parameter_ids" {
  description = "ID of the SSM parameter that stores the private subnets (empty list when not created)"
  value       = aws_ssm_parameter.private_subnets[*].id
}

output "private_subnets_parameter_arns" {
  description = "ARN of the SSM parameter that stores the private subnets (empty list when not created)"
  value       = aws_ssm_parameter.private_subnets[*].arn
}

output "private_albs_parameter_path" {
  description = "Path of the SSM parameter that stores the private ALBs"
  value       = local.private_albs_path
}

output "private_albs_parameter_ids" {
  description = "ID of the SSM parameter that stores the private ALBs (empty list when not created)"
  value       = aws_ssm_parameter.private_albs[*].id
}

output "private_albs_parameter_arns" {
  description = "ARN of the SSM parameter that stores the private ALBs (empty list when not created)"
  value       = aws_ssm_parameter.private_albs[*].arn
}

output "public_albs_parameter_path" {
  description = "Path of the SSM parameter that stores the public ALBs"
  value       = local.public_albs_path
}

output "public_albs_parameter_ids" {
  description = "ID of the SSM parameter that stores the public ALBs (empty list when not created)"
  value       = aws_ssm_parameter.public_albs[*].id
}

output "public_albs_parameter_arns" {
  description = "ARN of the SSM parameter that stores the public ALBs (empty list when not created)"
  value       = aws_ssm_parameter.public_albs[*].arn
}

output "vpc_id" {
  description = "VPC ID for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.vpc_id != null) ? var.vpc_id : local.vpc_id
}

output "azs" {
  description = "Availability zones for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.azs != null) ? var.azs : local.azs
}

output "public_subnet_ids" {
  description = "Public subnet IDs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.public_subnet_ids != null) ? var.public_subnet_ids : local.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.private_subnet_ids != null) ? var.private_subnet_ids : local.private_subnet_ids
}

output "intra_subnet_ids" {
  description = "Intra subnet IDs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.intra_subnet_ids != null) ? var.intra_subnet_ids : local.intra_subnet_ids
}

output "redshift_subnet_ids" {
  description = "Redshift subnet IDs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.redshift_subnet_ids != null) ? var.redshift_subnet_ids : local.redshift_subnet_ids
}

output "database_subnet_ids" {
  description = "Database subnet IDs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.database_subnet_ids != null) ? var.database_subnet_ids : local.database_subnet_ids
}

output "elasticache_subnet_ids" {
  description = "Elasticache subnet IDs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.elasticache_subnet_ids != null) ? var.elasticache_subnet_ids : local.elasticache_subnet_ids
}

output "outpost_subnet_ids" {
  description = "Outpost subnet IDs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.outpost_subnet_ids != null) ? var.outpost_subnet_ids : local.outpost_subnet_ids
}

output "public_alb_arns" {
  description = "Public ALB ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.public_alb_arns != null) ? var.public_alb_arns : local.public_alb_arns
}

output "private_alb_arns" {
  description = "Private ALB ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.private_alb_arns != null) ? var.private_alb_arns : local.private_alb_arns
}

output "public_alb_certificate_arns" {
  description = "Public ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.public_alb_certificate_arns != null) ? var.public_alb_certificate_arns : local.public_alb_certificate_arns
}

output "private_alb_certificate_arns" {
  description = "Private ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.private_alb_certificate_arns != null) ? var.private_alb_certificate_arns : local.private_alb_certificate_arns
}

output "alt_public_alb_arns" {
  description = "Alternative public ALB ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.alt_public_alb_arns != null) ? var.alt_public_alb_arns : local.alt_public_alb_arns
}

output "alt_private_alb_arns" {
  description = "Alternative private ALB ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.alt_private_alb_arns != null) ? var.alt_private_alb_arns : local.alt_private_alb_arns
}

output "alt_public_alb_certificate_arns" {
  description = "Alternative public ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.alt_public_alb_certificate_arns != null) ? var.alt_public_alb_certificate_arns : local.alt_public_alb_certificate_arns
}

output "alt_private_alb_certificate_arns" {
  description = "Alternative private ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.alt_private_alb_certificate_arns != null) ? var.alt_private_alb_certificate_arns : local.alt_private_alb_certificate_arns
}

output "public_certificate_arn" {
  description = "Public certificate ARN for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.public_certificate_arn != null) ? var.public_certificate_arn : local.public_certificate_arn
}

output "private_certificate_arn" {
  description = "Private certificate ARN for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.private_certificate_arn != null) ? var.private_certificate_arn : local.private_certificate_arn
}

output "cloudfront_certificate_arn" {
  description = "CloudFront certificate ARN for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.cloudfront_certificate_arn != null) ? var.cloudfront_certificate_arn : local.cloudfront_certificate_arn
}

output "public_zone_name" {
  description = "Public Route 53 zone name for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.public_zone_name != null) ? var.public_zone_name : local.public_zone_name
}

output "private_zone_name" {
  description = "Private Route 53 zone name for this network, from the input when set, otherwise from Parameter Store"
  value       = (var.create && var.private_zone_name != null) ? var.private_zone_name : local.private_zone_name
}
