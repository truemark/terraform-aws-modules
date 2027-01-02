variable "create_role" {
  description = "Whether to create role"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name to use on resources"
  type        = string
}

variable "path" {
  description = "Path to use on resources"
  default     = "/"
  type        = string
}

variable "tags" {
  description = "Tags to add to all resources"
  type        = map(string)
  default     = {}
}

variable "provider_url" {
  description = "Not used. Kept so that existing callers do not break."
  type        = list(string)
  default     = null
}

variable "role_policy_arns" {
  description = "IAM policy ARNs to attach to the role, keyed by a static name"
  type        = map(string)
  default     = {}
}

variable "subjects" {
  description = "GitHub repositories allowed to use this role, such as `my-org/my-repo:ref:refs/heads/main`. The `repo:` prefix is optional."
  type        = list(string)
  default     = []
}

variable "create_terraform_policy" {
  description = "Whether to create the policy for terraform access to S3 and Dynamo"
  type        = bool
  default     = true
}

variable "terraform_s3_bucket" {
  description = "Name of the terraform bucket holding terraform state information. Defaults to <account>-terraform-<region>."
  default     = null
  type        = string
}

variable "terraform_s3_prefix" {
  description = "Optional path prefix inside the terraform S3 bucket to grant access to."
  default     = "*"
  type        = string
}

variable "terraform_dynamodb_table" {
  description = "Name of the DynamoDB table holding terraform locks. Defaults to <account>-terraform-<region>."
  default     = null
  type        = string
}

variable "terraform_policy_tags" {
  description = "Tags to add to the terraform policy"
  type        = map(string)
  default     = {}
}

variable "policies" {
  description = "JSON policy documents to create as IAM policies and attach to the role"
  default     = []
  type        = list(string)
}

variable "allow_self_assume_role" {
  description = "Not used. Kept so that existing callers do not break."
  default     = true
  type        = bool
}

variable "max_session_duration" {
  description = "Maximum session duration in seconds between 3600 and 43200"
  type        = number
  default     = 22200 # A GitHub Actions job can run for 6 hours

  validation {
    condition     = var.max_session_duration >= 3600 && var.max_session_duration <= 43200
    error_message = "max_session_duration must be between 3600 and 43200 seconds."
  }
}
