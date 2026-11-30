resource "aws_s3_bucket" "app" {
  bucket = var.bucket_name
}

resource "aws_sqs_queue" "jobs" {
  name = var.queue_name
}

resource "aws_dynamodb_table" "items" {
  name         = var.table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_ssm_parameter" "environment" {
  name  = var.ssm_parameter_name
  type  = "String"
  value = var.environment
}
