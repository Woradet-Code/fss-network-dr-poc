output "key_name" {
  value = aws_key_pair.key_pair.key_name
  description = "This output will return the key_name string type"
}

output "key_id" {
  value = aws_key_pair.key_pair.id
  description = "This output will return the key_id string type"
}

output "key_arn" {
  value = aws_key_pair.key_pair.arn
  description = "This output will return the key_arn string type"
}
 
output "whoami" {
  value = data.aws_caller_identity.current.arn
}
