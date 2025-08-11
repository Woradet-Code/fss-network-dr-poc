output "network_interface_id" {
  value = aws_network_interface.interface.id
  description = "This output will return the string type"
}

output "network_interface_private_ip" {
  value = aws_network_interface.interface.private_ip
  description = "This output will return the string type"
}

output "network_interface_subnet_id" {
  value = aws_network_interface.interface.subnet_id
  description = "This output will return the string type"
}

output "whoami" {
  value = data.aws_caller_identity.current.arn
}


 

 