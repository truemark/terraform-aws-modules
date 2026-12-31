# AWS RDS Proxy

This terraform module creates an RDS proxy for use with MySQL and PostgreSQL and related resources.

## Quick Links
 * [AWS Terraform Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

## Example Usage
```
module "proxy" {
  source  = "truemark/modules/aws//modules/rds-proxy"
  version = "~> 0.4"

  name                    = "example"
  db_cluster_identifier   = "example-cluster"
  rds_security_group_id   = "sg-0123456789abcdef0"
  secret_arns             = [aws_secretsmanager_secret.db.arn]
  allowed_security_groups = [aws_security_group.app.id]
  subnets                 = ["subnet-061343678", "subnet-87654321"]
  vpc_id                  = "vpc-01234acffb5bd8"
}
```

No client can connect by default. Set `allowed_cidr_blocks` or `allowed_security_groups` to allow access.

The database must also accept connections from the proxy. Set `create_rds_ingress_rule = true` to add that rule to
`rds_security_group_id`. If that group defines its rules inline, as the `rds-mysql` and `rds-postgres` modules do, allow
the proxy subnets through `ingress_cidrs` instead, because Terraform would otherwise keep removing the added rule.
