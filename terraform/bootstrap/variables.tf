variable "region" {
  description = "The default region for AWS Resources"
  default     = "us-east-1"
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket to store Terraform state"
  type        = string
}

variable "dynamodb_name" {
  description = "The name of the DynamoDB table to use for Terraform state locking"
  type        = string
}

variable "environment" {
  description = "The environment for tagging purposes"
  type        = string
  default     = "test"
}

variable "extra_tags" {
  description = "Additional tags to add to your resources."
  type        = map(string)
  default     = {}
}

variable "project" {
  description = "The name of the project being worked on."
  type        = string
  default     = "IaC"
}