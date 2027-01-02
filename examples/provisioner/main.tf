provider "aws" {
  region = "us-west-2"
}

module "provisioner" {
  source = "../../modules/provisioner"

  name        = "my-service-provisioner"
  s3_prefix   = "my-service"
  policy_arns = ["arn:aws:iam::aws:policy/PowerUserAccess"]
}

output "s3_provisioner_policy_arn" {
  description = "ARN of the Terraform state policy"
  value       = module.provisioner.s3_provisioner_policy_arn
}
