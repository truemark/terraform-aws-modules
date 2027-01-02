variable "create_policies" {
  description = "Names of the bundled policies to create, such as `AllowPushToECR`"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags to add to all resources"
  type        = map(string)
  default     = {}
}
