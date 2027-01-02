# Provisioner

Creates an IAM role, and optionally an IAM user, for Terraform to use in automated
pipelines. It can limit access to one path in the Terraform state bucket.

## Usage

```hcl
module "provisioner" {
  source  = "truemark/modules/aws//modules/provisioner"
  version = "~> 0.6"

  name            = "my-service-provisioner"
  s3_prefix       = "my-service"
  trusted_account = "123456789012"
  policy_arns     = ["arn:aws:iam::aws:policy/PowerUserAccess"]
}
```

Any principal in `trusted_account` that has permission to call `sts:AssumeRole`
can assume the role.

For pipelines on Bitbucket, GitHub or GitLab, use the matching `*-oidc-provisioner`
module instead. It needs no long-lived credentials.

## Migrating from `truemark/provisioner/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/provisioner/aws"
version = "~> 1.1"

# After
source  = "truemark/modules/aws//modules/provisioner"
version = "~> 0.6"
```

Resource addresses are the same. What changed:

- `s3_prefix` can be left unset, which is its default. Before, the plan failed.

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
| [aws_iam_policy.provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_policy.provisioner_n](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_policy.s3_provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role.provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.attachments](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.provisioner_n](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.s3_provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_user.provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user) | resource |
| [aws_iam_user_policy_attachment.attachments](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_iam_user_policy_attachment.provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_iam_user_policy_attachment.provisioner_n](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_iam_user_policy_attachment.s3_provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |
| [aws_iam_policy_document.assume_role_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.s3_provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_partition.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/partition) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_create_role"></a> [create\_role](#input\_create\_role) | Whether to create an IAM role | `bool` | `true` | no |
| <a name="input_create_user"></a> [create\_user](#input\_create\_user) | Whether to create an IAM user | `bool` | `false` | no |
| <a name="input_description"></a> [description](#input\_description) | Description of the IAM role | `string` | `"User access role created by TrueMark terraform module terraform-aws-provisioner."` | no |
| <a name="input_max_session_duration"></a> [max\_session\_duration](#input\_max\_session\_duration) | Maximum session duration of the role in seconds, between 3600 and 43200 | `number` | `7200` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the IAM user and role, and prefix for their policies | `string` | n/a | yes |
| <a name="input_path"></a> [path](#input\_path) | Path of the IAM policies. The user and role always use `/`. | `string` | `"/"` | no |
| <a name="input_policies"></a> [policies](#input\_policies) | JSON policy documents to create as IAM policies and attach | `list(string)` | `[]` | no |
| <a name="input_policy"></a> [policy](#input\_policy) | JSON policy document to create as an IAM policy and attach | `string` | `null` | no |
| <a name="input_policy_arns"></a> [policy\_arns](#input\_policy\_arns) | ARNs of existing IAM policies to attach | `list(string)` | `[]` | no |
| <a name="input_s3_bucket"></a> [s3\_bucket](#input\_s3\_bucket) | Name of the terraform bucket holding terraform state information. Defaults to <account>-terraform. | `string` | `null` | no |
| <a name="input_s3_prefix"></a> [s3\_prefix](#input\_s3\_prefix) | Path prefix inside the terraform S3 bucket to grant access to. No state access is granted when null. | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to add to all resources | `map(string)` | `{}` | no |
| <a name="input_trusted_account"></a> [trusted\_account](#input\_trusted\_account) | ID of the AWS account allowed to assume the role. Defaults to the current account. | `string` | `null` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_provisioner_arn"></a> [provisioner\_arn](#output\_provisioner\_arn) | ARN of the IAM user |
| <a name="output_provisioner_id"></a> [provisioner\_id](#output\_provisioner\_id) | ID of the IAM user |
| <a name="output_provisioner_policy_arn"></a> [provisioner\_policy\_arn](#output\_provisioner\_policy\_arn) | ARN of the policy created from `policy` |
| <a name="output_s3_provisioner_policy_arn"></a> [s3\_provisioner\_policy\_arn](#output\_s3\_provisioner\_policy\_arn) | ARN of the Terraform state policy |
<!-- END_TF_DOCS -->
