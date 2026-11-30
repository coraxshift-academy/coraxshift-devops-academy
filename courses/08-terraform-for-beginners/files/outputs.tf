output "bucket_name" {
  description = "The bucket that was created."
  value       = aws_s3_bucket.app.bucket
}

output "queue_url" {
  description = "The queue URL, needed to send a message."
  value       = aws_sqs_queue.jobs.id
}

output "table_name" {
  description = "The DynamoDB table that was created."
  value       = aws_dynamodb_table.items.name
}

output "ssm_parameter" {
  description = "The SSM parameter holding the environment name."
  value       = aws_ssm_parameter.environment.name
}
