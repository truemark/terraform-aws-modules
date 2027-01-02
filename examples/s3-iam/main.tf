provider "aws" {
  region = "us-west-2"
}

data "aws_caller_identity" "current" {}

module "s3_iam" {
  source = "../../modules/s3-iam"

  name                    = "${data.aws_caller_identity.current.account_id}-my-service"
  versioning              = true
  version_expiration_days = 30
}

output "s3_bucket_arn" {
  description = "ARN of the bucket"
  value       = module.s3_iam.s3_bucket_arn
}
