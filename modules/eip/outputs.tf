output "aws_eip_id" {
  value = aws_eip.eip[*].id
  description = "This output will return the key_name string type"
}


output "aws_eip_address" {
  value = aws_eip.eip[*].address
  description = "This output will return the key_name string type"
}

output "eip_association_id" {
  value = aws_eip_association.eip_assoc[*].allocation_id
  # value = aws_eip_association.eip_assoc.allocation_id
}

output "whoami" {
  value = data.aws_caller_identity.current.arn
}

 

 