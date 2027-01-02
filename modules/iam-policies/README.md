# IAM Policies

A set of common IAM policies. Create them by name, or use the JSON from the
`policies` output in your own resources.

## Usage

```hcl
module "iam_policies" {
  source  = "truemark/modules/aws//modules/iam-policies"
  version = "~> 0.6"

  create_policies = ["AllowPushToECR", "DenySensitiveData"]
}
```

The policies are the JSON files in
[`policies`](https://github.com/truemark/terraform-aws-modules/tree/main/modules/iam-policies/policies).
Nothing is created unless it is named in `create_policies`. `AllowAll` grants full
administrator access.

## Migrating from `truemark/iam-policies/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/iam-policies/aws"
version = "~> 0.2"

# After
source  = "truemark/modules/aws//modules/iam-policies"
version = "~> 0.6"
```

Resource addresses are the same.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_policy.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_create_policies"></a> [create\_policies](#input\_create\_policies) | Names of the bundled policies to create, such as `AllowPushToECR` | `list(string)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to add to all resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_created_policy_arns"></a> [created\_policy\_arns](#output\_created\_policy\_arns) | ARNs of the created policies, keyed by name |
| <a name="output_created_policy_ids"></a> [created\_policy\_ids](#output\_created\_policy\_ids) | IDs of the created policies, keyed by name |
| <a name="output_policies"></a> [policies](#output\_policies) | JSON of every bundled policy, keyed by name |
<!-- END_TF_DOCS -->
