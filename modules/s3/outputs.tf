output "s3_name" {
  value = aws_s3_bucket.s3.bucket
  description = "This output will return the s3 bucket name string type"
}

output "s3_id" {
  value = aws_s3_bucket.s3.id
  description = "This output will return the s3 id string type"
}

output "s3_arn" {
  value = aws_s3_bucket.s3.arn
  description = "This output will return the s3 arn string type"
}

output "whoami" {
  value = data.aws_caller_identity.current.arn
}


 