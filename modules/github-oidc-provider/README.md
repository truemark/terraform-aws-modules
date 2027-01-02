# GitHub OIDC Provider

Creates an IAM OpenID Connect identity provider, so that GitHub Actions can assume
IAM roles without long-lived credentials. Create the roles with
[github-oidc-provisioner](https://github.com/truemark/terraform-aws-modules/tree/main/modules/github-oidc-provisioner).

## Usage

```hcl
module "github_oidc_provider" {
  source  = "truemark/modules/aws//modules/github-oidc-provider"
  version = "~> 0.6"
}
```

An AWS account can have only one provider for each URL.

The thumbprints are read from the live certificate chain on every plan, so a plan can
show a change after GitHub renews its certificates.

## Migrating from `truemark/github-oidc-provider/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/github-oidc-provider/aws"
version = "~> 0.0"

# After
source  = "truemark/modules/aws//modules/github-oidc-provider"
version = "~> 0.6"
```

Resource addresses are the same.

## Related links

- https://docs.github.com/en/actions/deployment/security-hardening-your-deployments/configuring-openid-connect-in-amazon-web-services

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0 |
| <a name="requirement_tls"></a> [tls](#requirement\_tls) | >= 3.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0 |
| <a name="provider_tls"></a> [tls](#provider\_tls) | >= 3.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_openid_connect_provider.github](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_openid_connect_provider) | resource |
| [tls_certificate.thumbprint](https://registry.terraform.io/providers/hashicorp/tls/latest/docs/data-sources/certificate) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_client_id_list"></a> [client\_id\_list](#input\_client\_id\_list) | List of client IDs (also known as audiences) for the IAM OIDC provider. Defaults to STS service if no values are provided | `list(string)` | `[]` | no |
| <a name="input_create_provider"></a> [create\_provider](#input\_create\_provider) | Whether to create the provider | `bool` | `true` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to add to the resources created | `map(string)` | `{}` | no |
| <a name="input_url"></a> [url](#input\_url) | The URL of the identity provider. Corresponds to the iss claim | `string` | `"https://token.actions.githubusercontent.com"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_provider_arn"></a> [provider\_arn](#output\_provider\_arn) | ARN of the OIDC provider |
| <a name="output_provider_id"></a> [provider\_id](#output\_provider\_id) | ID of the OIDC provider |
<!-- END_TF_DOCS -->
