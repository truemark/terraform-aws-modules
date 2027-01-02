# TrueMark Terraform AWS Modules

A collection of Terraform modules for AWS, maintained by
[TrueMark](https://truemark.io) and published to the
[Terraform Registry](https://registry.terraform.io).

## Usage

Each module lives under `modules/` and is consumed as a submodule of this
repository:

```hcl
module "example" {
  source  = "truemark/modules/aws//modules/<name>"
  version = "~> 1.0"
}
```

Pin a version. Releases follow [semantic versioning](https://semver.org), and a
single version covers every module in the repository.

See the `README.md` in each module directory for its inputs, outputs and a usage
example. Runnable examples live under `examples/`.

## Modules

### General

| Module |
|--------|
| [Standard Tags](https://github.com/truemark/terraform-aws-modules/tree/main/modules/standard-tags) |

### IAM and CI/CD access

| Module | Example |
|--------|---------|
| [Bitbucket OIDC Provider](https://github.com/truemark/terraform-aws-modules/tree/main/modules/bitbucket-oidc-provider) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/bitbucket-oidc-provider) |
| [Bitbucket OIDC Provisioner](https://github.com/truemark/terraform-aws-modules/tree/main/modules/bitbucket-oidc-provisioner) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/bitbucket-oidc-provisioner) |
| [GitHub OIDC Provider](https://github.com/truemark/terraform-aws-modules/tree/main/modules/github-oidc-provider) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/github-oidc-provider) |
| [GitHub OIDC Provisioner](https://github.com/truemark/terraform-aws-modules/tree/main/modules/github-oidc-provisioner) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/github-oidc-provisioner) |
| [GitLab OIDC Provider](https://github.com/truemark/terraform-aws-modules/tree/main/modules/gitlab-oidc-provider) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/gitlab-oidc-provider) |
| [GitLab OIDC Provisioner](https://github.com/truemark/terraform-aws-modules/tree/main/modules/gitlab-oidc-provisioner) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/gitlab-oidc-provisioner) |
| [IAM Policies](https://github.com/truemark/terraform-aws-modules/tree/main/modules/iam-policies) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/iam-policies) |
| [Provisioner](https://github.com/truemark/terraform-aws-modules/tree/main/modules/provisioner) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/provisioner) |
| [S3 Bucket with IAM Access](https://github.com/truemark/terraform-aws-modules/tree/main/modules/s3-iam) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/s3-iam) |

### Networking

| Module | Example |
|--------|---------|
| [VPC](https://github.com/truemark/terraform-aws-modules/tree/main/modules/vpc) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/vpc) |
| [NAT Instance](https://github.com/truemark/terraform-aws-modules/tree/main/modules/nat-instance) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/nat-instance) |
| [Network Parameters](https://github.com/truemark/terraform-aws-modules/tree/main/modules/network-parameters) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/network-parameters) |

### Database

| Module | Path | Example |
|---|---|---|
| [Database Prometheus Alerts](https://github.com/truemark/terraform-aws-modules/tree/main/modules/database-prometheus-alerts) | `database-prometheus-alerts` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/database-prometheus-alerts) |
| [Rds Aurora Alarms](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-aurora-alarms) | `rds-aurora-alarms` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-aurora-alarms) |
| [Rds Aurora Mysql](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-aurora-mysql) | `rds-aurora-mysql` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-aurora-mysql) |
| [Rds Aurora Mysql Serverless V2](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-aurora-mysql-serverless-v2) | `rds-aurora-mysql-serverless-v2` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-aurora-mysql-serverless-v2) |
| [Rds Aurora Postgres](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-aurora-postgres) | `rds-aurora-postgres` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-aurora-postgres) |
| [Rds Aurora Postgres Serverless V2](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-aurora-postgres-serverless-v2) | `rds-aurora-postgres-serverless-v2` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-aurora-postgres-serverless-v2) |
| [Rds Custom Mssql](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-custom-mssql) | `rds-custom-mssql` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-custom-mssql) |
| [Rds Custom Oracle](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-custom-oracle) | `rds-custom-oracle` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-custom-oracle) |
| [Rds Mssql](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-mssql) | `rds-mssql` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-mssql) |
| [Rds Mssql Alarms](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-mssql-alarms) | `rds-mssql-alarms` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-mssql-alarms) |
| [Rds Mysql](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-mysql) | `rds-mysql` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-mysql) |
| [Rds Oracle](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-oracle) | `rds-oracle` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-oracle) |
| [Rds Oracle Alarms](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-oracle-alarms) | `rds-oracle-alarms` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-oracle-alarms) |
| [Rds Postgres](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-postgres) | `rds-postgres` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-postgres) |
| [Rds Postgres Alarms](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-postgres-alarms) | `rds-postgres-alarms` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-postgres-alarms) |
| [Rds Proxy](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-proxy) | `rds-proxy` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-proxy) |
| [Rds Secret](https://github.com/truemark/terraform-aws-modules/tree/main/modules/rds-secret) | `rds-secret` | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/rds-secret) |
| [Redshift Cluster](https://github.com/truemark/terraform-aws-modules/tree/main/modules/redshift-cluster) | `redshift-cluster` |  |
| [Redshift Serverless](https://github.com/truemark/terraform-aws-modules/tree/main/modules/redshift-serverless) | `redshift-serverless` |  |

## Repository layout

```
modules/<name>/    a module
examples/<name>/   a runnable example that calls the module
```

## Development

From the module or example you changed:

```sh
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Modules do not configure providers or backends; the caller does.

## License

Licensed under the [Apache License, Version 2.0](https://github.com/truemark/terraform-aws-modules/blob/main/LICENSE).
