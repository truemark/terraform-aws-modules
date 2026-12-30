# Network Parameters

Stores and retrieves network identifiers, such as VPC IDs, subnet IDs and ALB
ARNs, using AWS Systems Manager Parameter Store.

## Usage

Automation that creates a network stores its identifiers:

```hcl
module "parameters" {
  source  = "truemark/modules/aws//modules/networking/network-parameters"
  version = "~> 0.2"

  name               = module.vpc.name
  vpc_id             = module.vpc.vpc_id
  azs                = module.vpc.azs
  private_subnet_ids = module.vpc.private_subnets
  public_subnet_ids  = module.vpc.public_subnets
}
```

Other automation looks them up by name:

```hcl
module "parameters" {
  source  = "truemark/modules/aws//modules/networking/network-parameters"
  version = "~> 0.2"

  name = "services"
}

output "vpc_id" {
  value = module.parameters.vpc_id
}
```

No parameter is created for an input that is `null` or an empty list.

## Migrating from `truemark/network-parameters/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/network-parameters/aws"
version = "~> 1.1"

# After
source  = "truemark/modules/aws//modules/networking/network-parameters"
version = "~> 0.2"
```

This module also replaces `truemark/network/aws//modules/parameters`. There, the
subnet and public ALB inputs defaulted to `[]`, so their outputs were empty
unless `create = false` was set. They now default to `null`, and the outputs
return the stored values.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.28 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.28 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_ssm_parameter.alt_private_alb_certificates](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.alt_private_albs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.alt_public_alb_certificates](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.alt_public_albs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.azs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.cloudfront_certificate](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.database_subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.elasticache_subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.intra_subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.outpost_subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.private_alb_certificates](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.private_albs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.private_certificate](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.private_subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.private_zone_name](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.public_alb_certificates](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.public_albs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.public_certificate](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.public_subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.public_zone_name](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.redshift_subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameter.vpc](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |
| [aws_ssm_parameters_by_path.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ssm_parameters_by_path) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_alt_private_alb_arns"></a> [alt\_private\_alb\_arns](#input\_alt\_private\_alb\_arns) | Alternative private ALB ARNs in this network | `list(string)` | `null` | no |
| <a name="input_alt_private_alb_certificate_arns"></a> [alt\_private\_alb\_certificate\_arns](#input\_alt\_private\_alb\_certificate\_arns) | Certificate ARNs on alternative private ALBs in this network | `list(string)` | `null` | no |
| <a name="input_alt_public_alb_arns"></a> [alt\_public\_alb\_arns](#input\_alt\_public\_alb\_arns) | Alternative public ALB ARNs in this network | `list(string)` | `null` | no |
| <a name="input_alt_public_alb_certificate_arns"></a> [alt\_public\_alb\_certificate\_arns](#input\_alt\_public\_alb\_certificate\_arns) | Certificate ARNs on alternative public ALBs in this network | `list(string)` | `null` | no |
| <a name="input_azs"></a> [azs](#input\_azs) | Availability zones for this network. ex. ["us-west-2a", "us-west-2b"] | `list(string)` | `null` | no |
| <a name="input_cloudfront_certificate_arn"></a> [cloudfront\_certificate\_arn](#input\_cloudfront\_certificate\_arn) | Default public certificate ARN to be used for CloudFront | `string` | `null` | no |
| <a name="input_create"></a> [create](#input\_create) | Set to false to disable creation of resources in this module. | `bool` | `true` | no |
| <a name="input_database_subnet_ids"></a> [database\_subnet\_ids](#input\_database\_subnet\_ids) | Database subnet IDs in this network | `list(string)` | `null` | no |
| <a name="input_elasticache_subnet_ids"></a> [elasticache\_subnet\_ids](#input\_elasticache\_subnet\_ids) | Elasticache subnet IDs in this network | `list(string)` | `null` | no |
| <a name="input_intra_subnet_ids"></a> [intra\_subnet\_ids](#input\_intra\_subnet\_ids) | Intra subnet IDs in this network | `list(string)` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Network name. This is usually the name of your VPC | `string` | n/a | yes |
| <a name="input_outpost_subnet_ids"></a> [outpost\_subnet\_ids](#input\_outpost\_subnet\_ids) | Outpost subnet IDs in this network | `list(string)` | `null` | no |
| <a name="input_prefix"></a> [prefix](#input\_prefix) | Prefix from which to store and retrieve parameters | `string` | `"/network"` | no |
| <a name="input_private_alb_arns"></a> [private\_alb\_arns](#input\_private\_alb\_arns) | Private ALB ARNs in this network | `list(string)` | `null` | no |
| <a name="input_private_alb_certificate_arns"></a> [private\_alb\_certificate\_arns](#input\_private\_alb\_certificate\_arns) | Certificate ARNs on private ALBs in this network | `list(string)` | `null` | no |
| <a name="input_private_certificate_arn"></a> [private\_certificate\_arn](#input\_private\_certificate\_arn) | Default private ACM certificate ARN for this network | `string` | `null` | no |
| <a name="input_private_subnet_ids"></a> [private\_subnet\_ids](#input\_private\_subnet\_ids) | Private subnets IDs in this network | `list(string)` | `null` | no |
| <a name="input_private_zone_name"></a> [private\_zone\_name](#input\_private\_zone\_name) | Default private route53 zone name for this network | `string` | `null` | no |
| <a name="input_public_alb_arns"></a> [public\_alb\_arns](#input\_public\_alb\_arns) | Public ALB ARNs in this network | `list(string)` | `null` | no |
| <a name="input_public_alb_certificate_arns"></a> [public\_alb\_certificate\_arns](#input\_public\_alb\_certificate\_arns) | Certificate ARNs on public ALBs in this network | `list(string)` | `null` | no |
| <a name="input_public_certificate_arn"></a> [public\_certificate\_arn](#input\_public\_certificate\_arn) | Default public ACM certificate ARN for this network | `string` | `null` | no |
| <a name="input_public_subnet_ids"></a> [public\_subnet\_ids](#input\_public\_subnet\_ids) | Public subnet IDs in this network | `list(string)` | `null` | no |
| <a name="input_public_zone_name"></a> [public\_zone\_name](#input\_public\_zone\_name) | Default public route53 zone name for this network | `string` | `null` | no |
| <a name="input_redshift_subnet_ids"></a> [redshift\_subnet\_ids](#input\_redshift\_subnet\_ids) | Redshift subnet IDs in this network | `list(string)` | `null` | no |
| <a name="input_suppress_tagging"></a> [suppress\_tagging](#input\_suppress\_tagging) | Set this to true to suppress built-in tags from being added to resources. | `bool` | `false` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to apply to resources created by this module | `map(string)` | `{}` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | ID of the VPC for this network | `string` | `null` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_alt_private_alb_arns"></a> [alt\_private\_alb\_arns](#output\_alt\_private\_alb\_arns) | Alternative private ALB ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_alt_private_alb_certificate_arns"></a> [alt\_private\_alb\_certificate\_arns](#output\_alt\_private\_alb\_certificate\_arns) | Alternative private ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_alt_public_alb_arns"></a> [alt\_public\_alb\_arns](#output\_alt\_public\_alb\_arns) | Alternative public ALB ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_alt_public_alb_certificate_arns"></a> [alt\_public\_alb\_certificate\_arns](#output\_alt\_public\_alb\_certificate\_arns) | Alternative public ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_azs"></a> [azs](#output\_azs) | Availability zones for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_azs_parameter_arns"></a> [azs\_parameter\_arns](#output\_azs\_parameter\_arns) | ARN of the SSM parameter that stores the availability zones (empty list when not created) |
| <a name="output_azs_parameter_ids"></a> [azs\_parameter\_ids](#output\_azs\_parameter\_ids) | ID of the SSM parameter that stores the availability zones (empty list when not created) |
| <a name="output_azs_parameter_path"></a> [azs\_parameter\_path](#output\_azs\_parameter\_path) | Path of the SSM parameter that stores the availability zones |
| <a name="output_cloudfront_certificate_arn"></a> [cloudfront\_certificate\_arn](#output\_cloudfront\_certificate\_arn) | CloudFront certificate ARN for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_database_subnet_ids"></a> [database\_subnet\_ids](#output\_database\_subnet\_ids) | Database subnet IDs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_elasticache_subnet_ids"></a> [elasticache\_subnet\_ids](#output\_elasticache\_subnet\_ids) | Elasticache subnet IDs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_intra_subnet_ids"></a> [intra\_subnet\_ids](#output\_intra\_subnet\_ids) | Intra subnet IDs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_outpost_subnet_ids"></a> [outpost\_subnet\_ids](#output\_outpost\_subnet\_ids) | Outpost subnet IDs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_private_alb_arns"></a> [private\_alb\_arns](#output\_private\_alb\_arns) | Private ALB ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_private_alb_certificate_arns"></a> [private\_alb\_certificate\_arns](#output\_private\_alb\_certificate\_arns) | Private ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_private_albs_parameter_arns"></a> [private\_albs\_parameter\_arns](#output\_private\_albs\_parameter\_arns) | ARN of the SSM parameter that stores the private ALBs (empty list when not created) |
| <a name="output_private_albs_parameter_ids"></a> [private\_albs\_parameter\_ids](#output\_private\_albs\_parameter\_ids) | ID of the SSM parameter that stores the private ALBs (empty list when not created) |
| <a name="output_private_albs_parameter_path"></a> [private\_albs\_parameter\_path](#output\_private\_albs\_parameter\_path) | Path of the SSM parameter that stores the private ALBs |
| <a name="output_private_certificate_arn"></a> [private\_certificate\_arn](#output\_private\_certificate\_arn) | Private certificate ARN for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_private_subnet_ids"></a> [private\_subnet\_ids](#output\_private\_subnet\_ids) | Private subnet IDs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_private_subnets_parameter_arns"></a> [private\_subnets\_parameter\_arns](#output\_private\_subnets\_parameter\_arns) | ARN of the SSM parameter that stores the private subnets (empty list when not created) |
| <a name="output_private_subnets_parameter_ids"></a> [private\_subnets\_parameter\_ids](#output\_private\_subnets\_parameter\_ids) | ID of the SSM parameter that stores the private subnets (empty list when not created) |
| <a name="output_private_subnets_parameter_path"></a> [private\_subnets\_parameter\_path](#output\_private\_subnets\_parameter\_path) | Path of the SSM parameter that stores the private subnets |
| <a name="output_private_zone_name"></a> [private\_zone\_name](#output\_private\_zone\_name) | Private Route 53 zone name for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_public_alb_arns"></a> [public\_alb\_arns](#output\_public\_alb\_arns) | Public ALB ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_public_alb_certificate_arns"></a> [public\_alb\_certificate\_arns](#output\_public\_alb\_certificate\_arns) | Public ALB certificate ARNs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_public_albs_parameter_arns"></a> [public\_albs\_parameter\_arns](#output\_public\_albs\_parameter\_arns) | ARN of the SSM parameter that stores the public ALBs (empty list when not created) |
| <a name="output_public_albs_parameter_ids"></a> [public\_albs\_parameter\_ids](#output\_public\_albs\_parameter\_ids) | ID of the SSM parameter that stores the public ALBs (empty list when not created) |
| <a name="output_public_albs_parameter_path"></a> [public\_albs\_parameter\_path](#output\_public\_albs\_parameter\_path) | Path of the SSM parameter that stores the public ALBs |
| <a name="output_public_certificate_arn"></a> [public\_certificate\_arn](#output\_public\_certificate\_arn) | Public certificate ARN for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_public_subnet_ids"></a> [public\_subnet\_ids](#output\_public\_subnet\_ids) | Public subnet IDs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_public_subnets_parameter_arns"></a> [public\_subnets\_parameter\_arns](#output\_public\_subnets\_parameter\_arns) | ARN of the SSM parameter that stores the public subnets (empty list when not created) |
| <a name="output_public_subnets_parameter_ids"></a> [public\_subnets\_parameter\_ids](#output\_public\_subnets\_parameter\_ids) | ID of the SSM parameter that stores the public subnets (empty list when not created) |
| <a name="output_public_subnets_parameter_path"></a> [public\_subnets\_parameter\_path](#output\_public\_subnets\_parameter\_path) | Path of the SSM parameter that stores the public subnets |
| <a name="output_public_zone_name"></a> [public\_zone\_name](#output\_public\_zone\_name) | Public Route 53 zone name for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_redshift_subnet_ids"></a> [redshift\_subnet\_ids](#output\_redshift\_subnet\_ids) | Redshift subnet IDs for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_vpc_id"></a> [vpc\_id](#output\_vpc\_id) | VPC ID for this network, from the input when set, otherwise from Parameter Store |
| <a name="output_vpc_parameter_arn"></a> [vpc\_parameter\_arn](#output\_vpc\_parameter\_arn) | ARN of the SSM parameter that stores the VPC (empty string when not created) |
| <a name="output_vpc_parameter_id"></a> [vpc\_parameter\_id](#output\_vpc\_parameter\_id) | ID of the SSM parameter that stores the VPC (empty string when not created) |
| <a name="output_vpc_parameter_path"></a> [vpc\_parameter\_path](#output\_vpc\_parameter\_path) | Path of the SSM parameter that stores the VPC |
<!-- END_TF_DOCS -->
