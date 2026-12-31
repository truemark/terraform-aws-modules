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
