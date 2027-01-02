# S3 Bucket with IAM Access

Creates an encrypted S3 bucket with public access blocked, IAM policies for read-only
and read-write access, and optional IAM users for those policies.

## Usage

```hcl
module "s3_iam" {
  source  = "truemark/modules/aws//modules/s3-iam"
  version = "~> 0.6"

  name                    = "123456789012-my-service"
  versioning              = true
  version_expiration_days = 30
}
```

Set only one of `expiration_days` and `version_expiration_days`. Each creates its own
lifecycle configuration, and S3 keeps only one per bucket, so they overwrite each
other.

## Migrating from `truemark/s3-iam/aws`

Change the module source and version, then run `terraform init -upgrade`:

```hcl
# Before
source  = "truemark/s3-iam/aws"
version = "~> 2.4"

# After
source  = "truemark/modules/aws//modules/s3-iam"
version = "~> 0.6"
```

Resource addresses are the same. What changed:

- The IAM policies and the SNS topic now get `tags`.
- `ownership` is validated.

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
| [aws_iam_policy.ro](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_policy.rw](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_user.ro](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user) | resource |
| [aws_iam_user.rw](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user) | resource |
| [aws_iam_user_policy_attachment.ro](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_iam_user_policy_attachment.rw](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_s3_bucket.s3](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_acl.acl](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_acl) | resource |
| [aws_s3_bucket_acl.acp](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_acl) | resource |
| [aws_s3_bucket_lifecycle_configuration.expiration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_lifecycle_configuration.version_expiration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_notification.bucket_notification](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_notification) | resource |
| [aws_s3_bucket_ownership_controls.s3](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_ownership_controls) | resource |
| [aws_s3_bucket_public_access_block.s3](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_public_access_block) | resource |
| [aws_s3_bucket_server_side_encryption_configuration.encryption](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_server_side_encryption_configuration) | resource |
| [aws_s3_bucket_versioning.versioning](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |
| [aws_sns_topic.bucket_notification_topic](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/sns_topic) | resource |
| [aws_canonical_user_id.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/canonical_user_id) | data source |
| [aws_iam_policy_document.bucket_notification_topic_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.ro](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.rw](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_partition.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/partition) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_acl"></a> [acl](#input\_acl) | Canned ACL applied to the bucket. Conflicts with enable\_cloudfront\_access. | `string` | `"private"` | no |
| <a name="input_block_public_acls"></a> [block\_public\_acls](#input\_block\_public\_acls) | Whether to block public ACLs on the bucket | `bool` | `true` | no |
| <a name="input_block_public_policy"></a> [block\_public\_policy](#input\_block\_public\_policy) | Whether to block public bucket policies | `bool` | `true` | no |
| <a name="input_create"></a> [create](#input\_create) | Determines if resources are created. | `bool` | `true` | no |
| <a name="input_create_bucket_notification_topic"></a> [create\_bucket\_notification\_topic](#input\_create\_bucket\_notification\_topic) | Creates a SNS topic to receive bucket notifications | `bool` | `false` | no |
| <a name="input_create_ro_user"></a> [create\_ro\_user](#input\_create\_ro\_user) | Whether to create an IAM user with read-only access | `bool` | `false` | no |
| <a name="input_create_rw_user"></a> [create\_rw\_user](#input\_create\_rw\_user) | Whether to create an IAM user with read-write access | `bool` | `false` | no |
| <a name="input_enable_cloudfront_access"></a> [enable\_cloudfront\_access](#input\_enable\_cloudfront\_access) | Whether to let CloudFront write standard access logs to the bucket | `bool` | `false` | no |
| <a name="input_expiration_days"></a> [expiration\_days](#input\_expiration\_days) | Days after which objects expire. Off when 0 or less. | `number` | `-1` | no |
| <a name="input_force_destroy"></a> [force\_destroy](#input\_force\_destroy) | Whether to delete the bucket even when it contains objects | `bool` | `false` | no |
| <a name="input_ignore_public_acls"></a> [ignore\_public\_acls](#input\_ignore\_public\_acls) | Whether to ignore public ACLs on the bucket | `bool` | `true` | no |
| <a name="input_kms_master_key_id"></a> [kms\_master\_key\_id](#input\_kms\_master\_key\_id) | Optional AWS KMS master key ID to use for SSE-KMS encryption | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Name to use on created resources | `string` | n/a | yes |
| <a name="input_ownership"></a> [ownership](#input\_ownership) | Object ownership. Valid values: BucketOwnerPreferred, ObjectWriter or BucketOwnerEnforced | `string` | `"BucketOwnerPreferred"` | no |
| <a name="input_path"></a> [path](#input\_path) | Path to use when creating IAM policies and IAM users | `string` | `"/"` | no |
| <a name="input_restrict_public_buckets"></a> [restrict\_public\_buckets](#input\_restrict\_public\_buckets) | Whether to restrict access to a bucket that has a public policy | `bool` | `true` | no |
| <a name="input_ro_user_name"></a> [ro\_user\_name](#input\_ro\_user\_name) | Name of the read-only user. Defaults to <name>-ro. | `string` | `null` | no |
| <a name="input_ro_user_tags"></a> [ro\_user\_tags](#input\_ro\_user\_tags) | A map of tags to add to the read-only IAM user. | `map(string)` | `{}` | no |
| <a name="input_rw_user_name"></a> [rw\_user\_name](#input\_rw\_user\_name) | Name of the read-write user. Defaults to <name>-rw. | `string` | `null` | no |
| <a name="input_rw_user_tags"></a> [rw\_user\_tags](#input\_rw\_user\_tags) | A map of tags to add to the read-write IAM user. | `map(string)` | `{}` | no |
| <a name="input_s3_tags"></a> [s3\_tags](#input\_s3\_tags) | A map of tags to add to the s3 bucket. | `map(string)` | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to add to all resources. | `map(string)` | `{}` | no |
| <a name="input_version_expiration_days"></a> [version\_expiration\_days](#input\_version\_expiration\_days) | Days after which noncurrent object versions expire. Needs versioning. Off when 0 or less. | `number` | `-1` | no |
| <a name="input_versioning"></a> [versioning](#input\_versioning) | Whether to turn on bucket versioning | `bool` | `false` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_iam_policy_ro_arn"></a> [iam\_policy\_ro\_arn](#output\_iam\_policy\_ro\_arn) | ARN of the read-only policy |
| <a name="output_iam_policy_ro_id"></a> [iam\_policy\_ro\_id](#output\_iam\_policy\_ro\_id) | ID of the read-only policy |
| <a name="output_iam_policy_ro_name"></a> [iam\_policy\_ro\_name](#output\_iam\_policy\_ro\_name) | Name of the read-only policy |
| <a name="output_iam_policy_rw_arn"></a> [iam\_policy\_rw\_arn](#output\_iam\_policy\_rw\_arn) | ARN of the read-write policy |
| <a name="output_iam_policy_rw_id"></a> [iam\_policy\_rw\_id](#output\_iam\_policy\_rw\_id) | ID of the read-write policy |
| <a name="output_iam_policy_rw_name"></a> [iam\_policy\_rw\_name](#output\_iam\_policy\_rw\_name) | Name of the read-write policy |
| <a name="output_iam_user_ro_arn"></a> [iam\_user\_ro\_arn](#output\_iam\_user\_ro\_arn) | ARN of the read-only IAM user |
| <a name="output_iam_user_ro_id"></a> [iam\_user\_ro\_id](#output\_iam\_user\_ro\_id) | ID of the read-only IAM user |
| <a name="output_iam_user_ro_name"></a> [iam\_user\_ro\_name](#output\_iam\_user\_ro\_name) | Name of the read-only IAM user |
| <a name="output_iam_user_rw_arn"></a> [iam\_user\_rw\_arn](#output\_iam\_user\_rw\_arn) | ARN of the read-write IAM user |
| <a name="output_iam_user_rw_id"></a> [iam\_user\_rw\_id](#output\_iam\_user\_rw\_id) | ID of the read-write IAM user |
| <a name="output_iam_user_rw_name"></a> [iam\_user\_rw\_name](#output\_iam\_user\_rw\_name) | Name of the read-write IAM user |
| <a name="output_s3_bucket_arn"></a> [s3\_bucket\_arn](#output\_s3\_bucket\_arn) | ARN of the bucket |
| <a name="output_s3_bucket_id"></a> [s3\_bucket\_id](#output\_s3\_bucket\_id) | ID of the bucket |
| <a name="output_s3_bucket_name"></a> [s3\_bucket\_name](#output\_s3\_bucket\_name) | Name of the bucket |
| <a name="output_s3_bucket_regional_domain_name"></a> [s3\_bucket\_regional\_domain\_name](#output\_s3\_bucket\_regional\_domain\_name) | Regional domain name of the bucket |
<!-- END_TF_DOCS -->
