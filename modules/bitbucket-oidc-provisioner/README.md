# Bitbucket OIDC Provisioner

Creates an IAM role that Bitbucket Pipelines can assume through an OpenID Connect
identity provider. Create the provider with
[bitbucket-oidc-provider](https://github.com/truemark/terraform-aws-modules/tree/main/modules/bitbucket-oidc-provider).

## Usage

```hcl
module "bitbucket_oidc_provisioner" {
  source  = "truemark/modules/aws//modules/bitbucket-oidc-provisioner"
  version = "~> 0.6"

  name                     = "my-service-provisioner"
  provider_urls            = ["https://api.bitbucket.org/2.0/workspaces/my-workspace/pipelines-config/identity/oidc"]
  allowed_repository_uuids = ["{00000000-0000-0000-0000-000000000000}"]
  terraform_s3_prefix      = "my-service"
}
```

Always set `allowed_repository_uuids`. When it is empty, every repository in the
workspace can assume the role.

`terraform_s3_prefix` defaults to `*`, which grants access to all state in the bucket
that sits under a prefix.

## Migrating from `truemark/bitbucket-oidc-provisioner/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/bitbucket-oidc-provisioner/aws"
version = "~> 0.0"

# After
source  = "truemark/modules/aws//modules/bitbucket-oidc-provisioner"
version = "~> 0.6"
```

Resource addresses are the same. What changed:

- `max_session_duration` is new. It defaults to 3600, the value used before.
- The policies created from `policies` now get `tags`.
- `policies` creates nothing when `create_role = false`. Before, the apply failed.

## Related links

- https://support.atlassian.com/bitbucket-cloud/docs/deploy-on-aws-using-bitbucket-pipelines-openid-connect/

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

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_bitbucket_service_provisioner"></a> [bitbucket\_service\_provisioner](#module\_bitbucket\_service\_provisioner) | terraform-aws-modules/iam/aws//modules/iam-assumable-role-with-oidc | 5.5.5 |

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_policy.provisioner_n](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_policy.terraform](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role_policy_attachment.provisioner_n](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.terraform](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |
| [aws_iam_policy_document.terraform](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_partition.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/partition) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_allow_self_assume_role"></a> [allow\_self\_assume\_role](#input\_allow\_self\_assume\_role) | Allow the role to assume itself | `bool` | `true` | no |
| <a name="input_allowed_repository_uuids"></a> [allowed\_repository\_uuids](#input\_allowed\_repository\_uuids) | UUIDs of the repositories allowed to use this role. When empty, every repository in the workspace can use it. | `list(string)` | `[]` | no |
| <a name="input_create_role"></a> [create\_role](#input\_create\_role) | Whether to create role | `bool` | `true` | no |
| <a name="input_create_terraform_policy"></a> [create\_terraform\_policy](#input\_create\_terraform\_policy) | Whether to create the policy for terraform access to S3 and Dynamo | `bool` | `true` | no |
| <a name="input_max_session_duration"></a> [max\_session\_duration](#input\_max\_session\_duration) | Maximum session duration in seconds, between 3600 and 43200 | `number` | `3600` | no |
| <a name="input_name"></a> [name](#input\_name) | Name to use on resources | `string` | n/a | yes |
| <a name="input_path"></a> [path](#input\_path) | Path to use on resources | `string` | `"/"` | no |
| <a name="input_policies"></a> [policies](#input\_policies) | JSON policy documents to create as IAM policies and attach to the role | `list(string)` | `[]` | no |
| <a name="input_provider_urls"></a> [provider\_urls](#input\_provider\_urls) | URLs for OIDC providers | `list(string)` | n/a | yes |
| <a name="input_role_policy_arns"></a> [role\_policy\_arns](#input\_role\_policy\_arns) | List of ARNs of IAM policies to attach to IAM role | `list(string)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to add to all resources | `map(string)` | `{}` | no |
| <a name="input_terraform_dynamodb_table"></a> [terraform\_dynamodb\_table](#input\_terraform\_dynamodb\_table) | Name of the DynamoDB table holding terraform locks. Defaults to <account>-terraform. | `string` | `null` | no |
| <a name="input_terraform_policy_tags"></a> [terraform\_policy\_tags](#input\_terraform\_policy\_tags) | Tags to add to the terraform policy | `map(string)` | `{}` | no |
| <a name="input_terraform_s3_bucket"></a> [terraform\_s3\_bucket](#input\_terraform\_s3\_bucket) | Name of the terraform bucket holding terraform state information. Defaults to <account>-terraform. | `string` | `null` | no |
| <a name="input_terraform_s3_prefix"></a> [terraform\_s3\_prefix](#input\_terraform\_s3\_prefix) | Optional path prefix inside the terraform S3 bucket to grant access to. | `string` | `"*"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_role_arn"></a> [role\_arn](#output\_role\_arn) | ARN of the IAM role |
| <a name="output_role_id"></a> [role\_id](#output\_role\_id) | Unique ID of the IAM role |
| <a name="output_role_name"></a> [role\_name](#output\_role\_name) | Name of the IAM role |
| <a name="output_role_path"></a> [role\_path](#output\_role\_path) | Path of the IAM role |
| <a name="output_terraform_policy_arn"></a> [terraform\_policy\_arn](#output\_terraform\_policy\_arn) | ARN of the Terraform state policy |
| <a name="output_terraform_policy_id"></a> [terraform\_policy\_id](#output\_terraform\_policy\_id) | ID of the Terraform state policy |
| <a name="output_terraform_policy_name"></a> [terraform\_policy\_name](#output\_terraform\_policy\_name) | Name of the Terraform state policy |
<!-- END_TF_DOCS -->
