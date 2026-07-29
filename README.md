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

### Networking

| Module | Example |
|--------|---------|
| [VPC](https://github.com/truemark/terraform-aws-modules/tree/main/modules/vpc) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/vpc) |
| [NAT Instance](https://github.com/truemark/terraform-aws-modules/tree/main/modules/nat-instance) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/nat-instance) |
| [Network Parameters](https://github.com/truemark/terraform-aws-modules/tree/main/modules/network-parameters) | [Example](https://github.com/truemark/terraform-aws-modules/tree/main/examples/network-parameters) |

### Database

| Module | Path | Example |
|---|---|---|
| [Database Prometheus Alerts](./modules/database/database-prometheus-alerts/README.md) | `database-prometheus-alerts` | [Example](./examples/database/database-prometheus-alerts) |
| [Rds Aurora Alarms](./modules/database/rds-aurora-alarms/README.md) | `rds-aurora-alarms` | [Example](./examples/database/rds-aurora-alarms) |
| [Rds Aurora Mysql](./modules/database/rds-aurora-mysql/README.md) | `rds-aurora-mysql` | [Example](./examples/database/rds-aurora-mysql) |
| [Rds Aurora Mysql Serverless V2](./modules/database/rds-aurora-mysql-serverless-v2/README.md) | `rds-aurora-mysql-serverless-v2` | [Example](./examples/database/rds-aurora-mysql-serverless-v2) |
| [Rds Aurora Postgres](./modules/database/rds-aurora-postgres/README.md) | `rds-aurora-postgres` | [Example](./examples/database/rds-aurora-postgres) |
| [Rds Aurora Postgres Serverless](./modules/database/rds-aurora-postgres-serverless/README.md) | `rds-aurora-postgres-serverless` | [Example](./examples/database/rds-aurora-postgres-serverless) |
| [Rds Aurora Postgres Serverless V2](./modules/database/rds-aurora-postgres-serverless-v2/README.md) | `rds-aurora-postgres-serverless-v2` | [Example](./examples/database/rds-aurora-postgres-serverless-v2) |
| [Rds Custom Mssql](./modules/database/rds-custom-mssql/README.md) | `rds-custom-mssql` | [Example](./examples/database/rds-custom-mssql) |
| [Rds Custom Oracle](./modules/database/rds-custom-oracle/README.md) | `rds-custom-oracle` | [Example](./examples/database/rds-custom-oracle) |
| [Rds Mssql](./modules/database/rds-mssql/README.md) | `rds-mssql` | [Example](./examples/database/rds-mssql) |
| [Rds Mssql Alarms](./modules/database/rds-mssql-alarms/README.md) | `rds-mssql-alarms` | [Example](./examples/database/rds-mssql-alarms) |
| [Rds Mysql](./modules/database/rds-mysql/README.md) | `rds-mysql` | [Example](./examples/database/rds-mysql) |
| [Rds Oracle](./modules/database/rds-oracle/README.md) | `rds-oracle` | [Example](./examples/database/rds-oracle) |
| [Rds Oracle Alarms](./modules/database/rds-oracle-alarms/README.md) | `rds-oracle-alarms` | [Example](./examples/database/rds-oracle-alarms) |
| [Rds Postgres](./modules/database/rds-postgres/README.md) | `rds-postgres` | [Example](./examples/database/rds-postgres) |
| [Rds Postgres Alarms](./modules/database/rds-postgres-alarms/README.md) | `rds-postgres-alarms` | [Example](./examples/database/rds-postgres-alarms) |
| [Rds Proxy](./modules/database/rds-proxy/README.md) | `rds-proxy` | [Example](./examples/database/rds-proxy) |
| [Rds Secret](./modules/database/rds-secret/README.md) | `rds-secret` | [Example](./examples/database/rds-secret) |
| [Redshift Cluster](./modules/database/redshift-cluster/README.md) | `redshift-cluster` |  |
| [Redshift Serverless](./modules/database/redshift-serverless/README.md) | `redshift-serverless` |  |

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
