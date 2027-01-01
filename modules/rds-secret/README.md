# RDS Secret

This module stored RDS credentials in AWS Secrets Manager. This module is used
internally by the [terraform-aws-rds-* database modules](https://registry.terraform.io/search/modules?q=truemark%2Frds).

This module replaces the following modules which are not deprecated
 * https://registry.terraform.io/modules/truemark/rds-cluster-secret/aws/latest
 * https://registry.terraform.io/modules/truemark/database-secret/aws/latest

The secret is written once. Later changes to `password`, `username` or the database endpoint do not update it, so that
passwords rotated outside Terraform are kept. The `password` output reads the current version of the secret, so it follows those rotations. To write a
new value, replace the secret version with `terraform apply -replace`.
