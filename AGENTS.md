# Project guidelines

This repository houses TrueMark's Terraform modules for AWS. It is public and is
published to the [Terraform Registry](https://registry.terraform.io). Everything
committed here is visible to the world: never commit account IDs, ARNs from real
accounts, customer names, internal hostnames, state files or `.tfvars` with real
values.

Do not ask me "How is Claude doing this session?"

Be less verbose in comments. Only add comments when you have a reason to.

Do not add a new provider or external module dependency without asking me first.

## How the registry sees this repository

The registry derives the module address from the repository name
`terraform-<PROVIDER>-<NAME>`, so `truemark/terraform-aws-modules` publishes as
`truemark/modules/aws`. Each module lives under `modules/` and is consumed as a
submodule:

```hcl
module "example" {
  source  = "truemark/modules/aws//modules/<name>"
  version = "~> 1.0"
}
```

- Releases are git tags of the form `vX.Y.Z`; that is this repository's
  convention. The registry publishes a release for any semantic-version tag,
  with or without the `v` prefix, so never push an unprefixed `X.Y.Z` tag. One
  tag versions every module in the repository together.
- Follow semantic versioning. Renaming or removing a variable or output,
  changing a variable's type or default in a way that alters a plan, raising a
  minimum Terraform or provider version, and anything that forces a resource to
  be replaced are all breaking changes and need a major version.
- When a resource is renamed or moved inside a module, add a `moved` block so
  consumers do not get a destroy and create.
- Do not create or push tags, and do not publish a release, unless I ask.

## Layout

```
modules/<name>/
  main.tf         resources
  variables.tf    inputs
  outputs.tf      outputs
  versions.tf     required_version and required_providers
  README.md       what it does, a usage example, inputs and outputs
examples/<name>/  a runnable root module that calls modules/<name>
```

The root of the repository keeps a `README.md` and `LICENSE`, which the registry
displays. Module directory names are lowercase and hyphenated. Do not nest
modules in category directories: the registry only lists `modules/<name>` and
`examples/<name>`. Use absolute GitHub URLs for links in READMEs, because relative
links break on the registry.

## Writing modules

- A module never declares a `provider` block or a backend. It declares
  `required_providers` in `versions.tf` and the caller configures the provider.
  When a module needs more than one AWS provider (a second region or account),
  use `configuration_aliases`.
- Set `required_version` and give each provider a minimum version constraint
  (`>= x.y`). Do not pin an upper bound or an exact version in a module; that is
  the caller's decision.
- Every variable has a `type` and a `description`. Every output has a
  `description`. Add `validation` blocks where a bad value would otherwise fail
  late or confusingly at apply time.
- Mark variables and outputs that carry secrets as `sensitive`.
- Prefer secure defaults: encryption on, public access off, least-privilege IAM.
  A caller should have to opt in to anything less safe.
- Accept a `tags` variable of `map(string)` and apply it to every taggable
  resource. Do not set `default_tags`; that belongs to the caller's provider.
- Use `for_each` over `count` for collections so that removing one item does not
  reindex the rest. `count` is fine for a single optional resource.
- Do not hardcode regions, partitions or account IDs. Use the
  `aws_region`, `aws_partition` and `aws_caller_identity` data sources.
- Write IAM policies with `aws_iam_policy_document` rather than inline JSON.
- Names use `snake_case` for resources, variables, outputs and locals.

## Before you call a change done

Run these from the module or example you touched and report what they printed:

```sh
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Also run `tflint` and `terraform test` where the module has configuration or
tests for them. If a tool is not installed, say so rather than skipping it
silently. Never run `terraform apply` or `terraform destroy`, and do not run
`terraform plan` against a real account, unless I ask.

When a module's variables or outputs change, update its `README.md` and its
example in the same change.

Check provider resource arguments against current documentation instead of
relying on memory; the AWS provider changes often. The `terraform` MCP server
(Terraform Registry, needs Docker running) and the `opentofu` MCP server
(OpenTofu Registry) are registered for this, with `context7` as a fallback.
