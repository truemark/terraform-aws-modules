variable "name" {
  description = "Name of the IAM user and role, and prefix for their policies"
  type        = string
}

variable "description" {
  description = "Description of the IAM role"
  type        = string
  default     = "User access role created by TrueMark terraform module terraform-aws-provisioner."
}

variable "create_user" {
  description = "Whether to create an IAM user"
  type        = bool
  default     = false
}

variable "create_role" {
  description = "Whether to create an IAM role"
  type        = bool
  default     = true
}

variable "s3_bucket" {
  description = "Name of the terraform bucket holding terraform state information. Defaults to <account>-terraform."
  default     = null
  type        = string
}

variable "s3_prefix" {
  description = "Path prefix inside the terraform S3 bucket to grant access to. No state access is granted when null."
  default     = null
  type        = string
}

variable "policy" {
  description = "JSON policy document to create as an IAM policy and attach"
  default     = null
  type        = string
}

variable "policies" {
  description = "JSON policy documents to create as IAM policies and attach"
  default     = []
  type        = list(string)
}

variable "policy_arns" {
  description = "ARNs of existing IAM policies to attach"
  default     = []
  type        = list(string)
}

variable "path" {
  description = "Path of the IAM policies. The user and role always use `/`."
  default     = "/"
  type        = string
}

variable "trusted_account" {
  description = "ID of the AWS account allowed to assume the role. Defaults to the current account."
  default     = null
  type        = string
}

variable "max_session_duration" {
  description = "Maximum session duration of the role in seconds, between 3600 and 43200"
  type        = number
  default     = 7200

  validation {
    condition     = var.max_session_duration >= 3600 && var.max_session_duration <= 43200
    error_message = "max_session_duration must be between 3600 and 43200 seconds."
  }
}

variable "tags" {
  description = "Tags to add to all resources"
  type        = map(string)
  default     = {}
}
