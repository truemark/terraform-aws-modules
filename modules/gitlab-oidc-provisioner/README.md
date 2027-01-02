# GitLab OIDC Provisioner

Creates an IAM role that GitLab CI/CD jobs can assume through an OpenID Connect
identity provider. The provider must already exist. Create it with
[gitlab-oidc-provider](https://github.com/truemark/terraform-aws-modules/tree/main/modules/gitlab-oidc-provider).

## Usage

```hcl
module "gitlab_oidc_provisioner" {
  source  = "truemark/modules/aws//modules/gitlab-oidc-provisioner"
  version = "~> 0.6"

  role_name           = "my-service-provisioner"
  subjects            = ["project_path:my-group/my-service:ref_type:branch:ref:main"]
  terraform_s3_prefix = "my-service"
}
```

`terraform_s3_prefix` defaults to `*`, which grants access to all state in the bucket
that sits under a prefix.

## GitLab CI/CD configuration

```yaml
assume_aws_role:
  image:
    name: amazon/aws-cli:latest
    entrypoint: [""]
  id_tokens:
    GITLAB_OIDC_TOKEN:
      aud: https://gitlab.com
  script:
    - export $(printf "AWS_ACCESS_KEY_ID=%s AWS_SECRET_ACCESS_KEY=%s AWS_SESSION_TOKEN=%s"
      $(aws sts assume-role-with-web-identity
      --role-arn "${AWS_ROLE_ARN}"
      --role-session-name "GitLabRunner-${CI_PROJECT_ID}-${CI_PIPELINE_ID}"
      --web-identity-token "${GITLAB_OIDC_TOKEN}"
      --duration-seconds 3600
      --query "Credentials.[AccessKeyId,SecretAccessKey,SessionToken]"
      --output text))
    - aws sts get-caller-identity
```

## Migrating from `truemark/gitlab-oidc-provisioner/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/gitlab-oidc-provisioner/aws"
version = "~> 0.0"

# After
source  = "truemark/modules/aws//modules/gitlab-oidc-provisioner"
version = "~> 0.6"
```

Resource addresses are the same. What changed:

- AWS provider 4.x and 5.x now work. The old module needed 6.0 or later.
- The policies created from `policies` now get `tags`.
- `policies` creates nothing when `create_role = false`. Before, the plan failed.

## Related links

- https://docs.gitlab.com/integration/openid_connect_provider/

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
| [aws_iam_policy.provisioner_n](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_policy.terraform](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role.gitlab_provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.gitlab_provisioner](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.provisioner_n](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.terraform](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |
| [aws_iam_openid_connect_provider.gitlab](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_openid_connect_provider) | data source |
| [aws_iam_policy_document.assume_role_with_oidc](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.terraform](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_partition.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/partition) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/region) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_allow_self_assume_role"></a> [allow\_self\_assume\_role](#input\_allow\_self\_assume\_role) | Allow the role to assume itself | `bool` | `true` | no |
| <a name="input_create_role"></a> [create\_role](#input\_create\_role) | Whether to create role | `bool` | `true` | no |
| <a name="input_create_terraform_policy"></a> [create\_terraform\_policy](#input\_create\_terraform\_policy) | Whether to create the policy for terraform access to S3 and Dynamo | `bool` | `true` | no |
| <a name="input_description"></a> [description](#input\_description) | Description of the IAM role | `string` | `"gitlab-provisioner"` | no |
| <a name="input_force_detach_policies"></a> [force\_detach\_policies](#input\_force\_detach\_policies) | Whether policies should be detached from this role when destroying | `bool` | `false` | no |
| <a name="input_max_session_duration"></a> [max\_session\_duration](#input\_max\_session\_duration) | Maximum session duration in seconds between 3600 and 43200 | `number` | `22200` | no |
| <a name="input_path"></a> [path](#input\_path) | Path to use on resources | `string` | `"/"` | no |
| <a name="input_policies"></a> [policies](#input\_policies) | JSON policy documents to create as IAM policies and attach to the role | `list(string)` | `[]` | no |
| <a name="input_provider_url"></a> [provider\_url](#input\_provider\_url) | The URL of the identity provider. Corresponds to the iss claim. Use https://gitlab.com for GitLab SaaS or your GitLab instance URL | `string` | `"https://gitlab.com"` | no |
| <a name="input_role_name"></a> [role\_name](#input\_role\_name) | Name of the IAM role and prefix for its policies | `string` | `"gitlab-provisioner"` | no |
| <a name="input_role_policy_arns"></a> [role\_policy\_arns](#input\_role\_policy\_arns) | IAM policy ARNs to attach to the role, keyed by a static name | `map(string)` | `{}` | no |
| <a name="input_subjects"></a> [subjects](#input\_subjects) | GitLab subjects allowed to use this role, such as `project_path:my-group/my-project:ref_type:branch:ref:main`. Wildcards are allowed. | `list(string)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to add to all resources | `map(string)` | `{}` | no |
| <a name="input_terraform_dynamodb_table"></a> [terraform\_dynamodb\_table](#input\_terraform\_dynamodb\_table) | Name of the DynamoDB table holding terraform locks. Defaults to <account>-terraform-<region>. | `string` | `null` | no |
| <a name="input_terraform_policy_tags"></a> [terraform\_policy\_tags](#input\_terraform\_policy\_tags) | Tags to add to the terraform policy | `map(string)` | `{}` | no |
| <a name="input_terraform_s3_bucket"></a> [terraform\_s3\_bucket](#input\_terraform\_s3\_bucket) | Name of the terraform bucket holding terraform state information. Defaults to <account>-terraform-<region>. | `string` | `null` | no |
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
