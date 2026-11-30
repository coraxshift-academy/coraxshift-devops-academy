variable "aws_region" {
  description = "Region the provider signs requests for. The emulator ignores it, real AWS does not."
  type        = string
  default     = "us-east-1"
}

variable "localstack_endpoint" {
  description = "Where the local AWS emulator listens. Leave as is for the free local path."
  type        = string
  default     = "http://localhost:4566"
}

variable "bucket_name" {
  description = "Name of the S3 bucket to create."
  type        = string
  default     = "coraxshift-terraform-bucket"
}

variable "queue_name" {
  description = "Name of the SQS queue to create."
  type        = string
  default     = "coraxshift-terraform-jobs"
}

variable "table_name" {
  description = "Name of the DynamoDB table to create."
  type        = string
  default     = "coraxshift-terraform-items"
}

variable "ssm_parameter_name" {
  description = "Name of the SSM parameter that holds the environment name."
  type        = string
  default     = "/coraxshift/environment"
}

variable "environment" {
  description = "Value stored in the SSM parameter."
  type        = string
  default     = "local"
}
