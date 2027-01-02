# Bitbucket OIDC Provider

Creates an IAM OpenID Connect identity provider, so that Bitbucket Pipelines can
assume IAM roles without long-lived credentials. Create the roles with
[bitbucket-oidc-provisioner](https://github.com/truemark/terraform-aws-modules/tree/main/modules/bitbucket-oidc-provisioner).

## Usage

```hcl
module "bitbucket_oidc_provider" {
  source  = "truemark/modules/aws//modules/bitbucket-oidc-provider"
  version = "~> 0.6"

  workspace_name = "my-workspace"
  workspace_uuid = "{00000000-0000-0000-0000-000000000000}"
}
```

An AWS account can have only one provider for each URL.

## Migrating from `truemark/bitbucket-oidc-provider/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/bitbucket-oidc-provider/aws"
version = "~> 0.0"

# After
source  = "truemark/modules/aws//modules/bitbucket-oidc-provider"
version = "~> 0.6"
```

Resource addresses are the same.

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

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_openid_connect_provider.bitbucket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_openid_connect_provider) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_additional_thumbprints"></a> [additional\_thumbprints](#input\_additional\_thumbprints) | Additional thumbprints | `list(string)` | `[]` | no |
| <a name="input_create_provider"></a> [create\_provider](#input\_create\_provider) | Whether to create the provider | `bool` | `true` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to add to all resources | `map(string)` | `{}` | no |
| <a name="input_workspace_name"></a> [workspace\_name](#input\_workspace\_name) | Name of the Bitbucket workspace | `string` | n/a | yes |
| <a name="input_workspace_uuid"></a> [workspace\_uuid](#input\_workspace\_uuid) | UUID of the Bitbucket workspace | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_provider_arn"></a> [provider\_arn](#output\_provider\_arn) | ARN of the OIDC provider |
| <a name="output_provider_client_id_list"></a> [provider\_client\_id\_list](#output\_provider\_client\_id\_list) | Client IDs (audiences) of the OIDC provider |
| <a name="output_provider_id"></a> [provider\_id](#output\_provider\_id) | ID of the OIDC provider |
| <a name="output_provider_thumbprint_list"></a> [provider\_thumbprint\_list](#output\_provider\_thumbprint\_list) | Certificate thumbprints of the OIDC provider |
| <a name="output_provider_url"></a> [provider\_url](#output\_provider\_url) | URL of the OIDC provider |
<!-- END_TF_DOCS -->
